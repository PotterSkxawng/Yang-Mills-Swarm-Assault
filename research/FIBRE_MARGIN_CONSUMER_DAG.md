# Fibre margin in the Wall-II SDPI/Gram consumer DAG: jointly sufficient, not necessary, strictly conservative

## Integrator card

| Field | Content |
|---|---|
| **Title** | Fibre margin `alpha_D` in the SDPI/Gram/Wall-II consumer DAG: classification, exact constants, missing-hypothesis register |
| **Ledger item moved** | Campaign C06-L7 (bridge to SDPI/Gram/Wall-II: is fibre margin sufficient, necessary, or only conservative?) - from `OPEN` to line-locked three-way classification; consumer-side cut of C06-L8 (exact missing-estimate list) |
| **Exact claims** | (1) **Three-way classification** (`PROVED` finite-block algebra): fibre margin `alpha_D=1/lambda_min(D_block)` is **(a) jointly sufficient** with weighted coherence `(W)`: `(F)+(W) => kappa<=A_D K_W/n'^2`, hence `K_1=A_D K_W/8` on a dyadic step `n'=2n_{j-1}`; **(b) not necessary**: exact admissible block and hidden-layer realization with `alpha_D->infinity` while `W,kappa` are unchanged, sharp replacement `c_*=kappa n'^2/W in [1/lambda_max(D), alpha_D]`, with uniform `(W)=>M2` iff `sup c_*<infinity`; **(c) strictly conservative for SDPI**: `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)`, sharp scalar family `T_c=[[1,c],[c,1]]` with `alpha_D=1`, `alpha_SDPI=1/(1-c^2)->infinity`, and `(S) alpha_SDPI<=u-m => alpha_D<=u-m`, so `(F)` is redundant in the full Wall-II consumer theorem given `(S)` (sharper `K_1=(u-m)K_W/8`). (2) **Consumer DAG** (`PROVED-CONDITIONAL` structure): the only consumer branch from fibre-margin outputs to a continuum target is the Wall-II chain `kappa -> sharp Gram frontier -> Cor. 102 BP(n_k,varpi) -> repaired gap m_*^{imp}=varpi/(16e^2 ell)`; there is **no edge** from fibre margin (or `W`, `D_block`) to Wall-I `E <=> (B_*)` or to constructive-existence gates `I1, I2, E`. (3) **Missing-hypothesis register** with 26 named gate tokens (23-gate required set) and exact constants. (4) **Consumer errata**: inherited sample "`varpi >= 0.279018`" is false (exact `(1/2)e^{-7/12}=0.2790175986...`; correct `0.279017<varpi<0.279018`); `(F)` redundancy; `a_0` notation collision; `Cor. 2.2(c)` "iff" corrected by `c_*`; S1 `c0=1` admissibility flag. |
| **Labels** | Finite-block/algebra theorems: `PROVED`; consumer chain for actual Wilson: `PROVED-CONDITIONAL`; hidden-layer/coherence counterexamples: `COUNTEREXAMPLE` in stated non-Wilson/model classes; all actual 4D SU(2) Wilson inputs: `OPEN`. |
| **Scope** | Every theorem here is exact finite-dimensional operator algebra or a conditional statement about named consumer hypotheses. **No actual 4D SU(2) Wilson estimate is proved**; all actual-Wilson gates (`(F)`, `(W)`, `(S)`, `(B)`, `(M1)-(M4)`, `(B_*)`, `SC-W`, `FT-W`, `I1`, `I2`, `E`) remain `OPEN`; the Clay problem remains open. |
| **Key constants** | `W=n'^2||C^*A^{-1/2}||^2`; `kappa=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`; `alpha_D=1/lambda_min(D_block)`; `c_*=kappa n'^2/W`; `K_1=A_D K_W/8`; `K_1^*=n_0(1-a)^2/(4(1+a))`; `C_B^*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`, `r=u/m>1`; `Gamma_k<=exp(2K_inf/n_0+8rK_1^2/(3n_0^2))`, `n_0>=2K_1`; `varpi=min(1/2,1/u)/Gamma_k`; `m_*^{imp}=varpi/(16e^2 ell)`, `ell=n_0 frak{a}_0`; wall-I root `x_*=0.002711571818...`; `u=m, r=2` sample `log Gamma<=7/12`, `Gamma<=1.7920015...`, `varpi=0.2790175986...`. |
| **Files** | `REPORT.md` (this report), `checks.py` -> `checks.log` (pure Python 3 stdlib, deterministic, **138 PASS / 0 FAIL**, exit 0, includes tamper/negative controls) |
| **One-line public summary** | Exact consumer map for fibre margin `alpha_D`: jointly sufficient with weighted coherence, unnecessary for M2 (sharp replacement `c_*`), strictly conservative for SDPI, and confined to the Wall-II branch with every missing actual-Wilson hypothesis named. |
| **Opening exploited** | The tension between seeds: fibre margin is called "conservative sufficient" for SDPI yet proved "not necessary" for `W`/M2 and unable to bound `alpha_SDPI`; no single consumer map states where `alpha_D` enters, where it is strictly redundant/stronger, and which hypothesis is missing at each edge. |

---

## 0. Verdict at a glance

1. **Three-way classification for C06-L7 (`PROVED` algebra).**
   - **Sufficient (jointly, not alone).** `(F) alpha_D<=A_D` plus `(W) W<=K_W` gives `kappa<=A_D K_W/n'^2`; on dyadic rung `n'=n_j=2n_{j-1}` (`n_{j-1}>=2`) this is `kappa<=K_1/n_{j-1}`, `K_1=A_D K_W/8`. Fibre margin alone is never sufficient: it places no bound on `W` or on `alpha_SDPI`.
   - **Not necessary.** An exact admissible block `A=1`, `C=(1/n')|e_1><e_1|`, `D=diag(1,eps)` has `W=1`, `kappa=1/n'^2`, `c_*=1=1/lambda_max(D)`, while `alpha_D=1/eps -> infinity`. The same pattern is realized by the local product `SU(2)xZ2` hidden-layer measure. The sharp coupled-channel constant is
     `c_* := kappa n'^2/W = ||D^{-1/2}X||^2/||X||^2` (`X=C^*A^{-1/2}`), with `1/lambda_max(D) <= c_* <= alpha_D` and `kappa = c_* W/n'^2`; uniform `(W)=>M2` holds iff `sup c_*<infinity`, not iff `sup alpha_D<infinity` (erratum to the seed "iff" in Cor. 2.2(c)).
   - **Strictly conservative for SDPI.** `alpha_D <= alpha_SDPI := 1/lambda_min(S_V) <= alpha_D/(1-kappa)`, with `S_V=D-C^*A^{-1}C`. Equality on the right is attained by `T_c=[[1,c],[c,1]]` (`alpha_D=1`, `kappa=c^2`, `alpha_SDPI=1/(1-c^2)`), which is unbounded as `c->1`: fibre margin alone cannot bound the Schur/SDPI threshold. Because `alpha_D<=alpha_SDPI`, the SDPI margin `(S) alpha_SDPI<=u-m` implies `(F)` with `A_D=u-m`; hence `(F)` is **redundant** in the full consumer theorem once `(S)` is assumed, and the sharper choice is `K_1=min(A_D,u-m)K_W/8`.

2. **Consumer DAG.** The accepted fibre-margin outputs feed exactly one continuum consumer: the Wall-II SDPI/Gram chain
   `C06 sandwich => (F)+(W) => kappa_j<=K_1/n_{j-1}` **plus** `(S) alpha_SDPI<=u-m`, `(B) beta_0<=1+K_0/n_{j-1}` `=>` sharp Gram frontier `C_B^*(n_{j-1})` `=>` dyadic product `Gamma_k` `=>` Cor. 102 `BP(n_k,varpi)` `=>` repaired gap `m_*^{imp}=varpi/(16e^2 ell)`.
   The alternative diagonal-coherence route `R_coh<=Cn'^3` + fibre margin gives only `kappa<=A_D C/n'` (`K_1=A_D C/2`): `K_1=A_D` with the proved `C=2`, `K_1=A_D/2` after the residual coherence lemma, versus `K_1=A_D K_W/8` (4x sharper for `K_W=1`). There is **no consumer edge** from `alpha_D`, `D_block`, `W`, or `kappa` to Wall-I `E <=> (B_*)`, and no edge to constructive-existence gates `I1`, `I2`, `E`; cross-wall bridges `SC-W` (Wall-I => Wall-II) and `FT-W` (Wall-II => Wall-I) remain `OPEN`.

3. **Exact missing-hypothesis register.** Every actual-Wilson gate is named with its exact statement in §4: `(F), (W), (S), (B)`; the equivalent scale-asymptotic form `(M1)= (B)`, `(M2)=` uniform `kappa<=K_1/n^2` (or `K_1/n` for the fixed-margin branch), `(M3)=` `alpha_SDPI` upper bound (`u=1+a+m`, `m>0`; `C_A^0=1` needs `alpha<=1-c/n`, unproved), `(M4)=` uniformity for all intermediate non-Wilson tower laws; Wall-I `(B_*)`; cross-wall `SC-W`, `FT-W`; existence gates `R47, R_F1, R_B5P, R_CH2, R_TR2, R_BIRTH, R_EXT, R_WALK, R_REFINV, R_FRAMEE1, I1, I2, E`; endpoint requirements `(H1)`, Def.-44 limit, repaired Theorem A'/B2 regularity, nontriviality/bounded-`Z`/AC.

4. **Consumer errata (details §5).** (i) The seed sample "`varpi >= 0.279018`" is a rounding-direction slip: exact `varpi=(1/2)e^{-7/12}=0.2790175986...`, so `0.279017 < varpi < 0.279018`; the seed check's 40-term Taylor partial sum is a lower bound on `e^{7/12}`, so `0.5/s_40` is an upper bound on `varpi` and needs a Taylor remainder for a lower bound (we supply a rigorous rational interval). (ii) Notation collision `a_0`: fibre-margin bound `A_D` vs lattice spacing in `ell=n_0 a_0`; rename the latter `frak a_0`. (iii) `(F)` is redundant in the consumer theorem once `(S)` holds. (iv) `Cor. 2.2(c)` "iff" corrected via `c_*`. (v) The S1 scalar block with `c0=1` violates `T<=c0 I`; it is admissible only for `c0>=1+1/n'^2`.

5. **Exact labels.** Finite-block theorems, bracket, `c_*` identity, Gram frontier, margin optimization, error intervals: `PROVED`. Consumer chain for actual Wilson: `PROVED-CONDITIONAL`. Local `SU(2)xZ2` hidden-layer counterexample and coherence-route inputs: `COUNTEREXAMPLE`/model-class or `PROVED`/model-class as marked. Actual 4D SU(2) Wilson: `OPEN` throughout.

---

## 1. Definitions, operator dictionary, and notation hygiene

Let `T=L'` be the positive block operator on `L^2(mu')=H_c direct-sum H_v` with blocks

\[
T=\begin{pmatrix}A&C\\ C^*&D\end{pmatrix},\qquad A>0,\quad D=D_{\rm block}>0,
\]

and (for the SDPI dictionary) `S_V:=D-C^*A^{-1}C>0`. Set

\[
W:=n'^2\|C^*A^{-1/2}\|^2,\qquad
\kappa:=\|A^{-1/2}CD^{-1}C^*A^{-1/2}\|\in[0,1),\qquad
\alpha_D:=\|D^{-1}\|=\frac{1}{\lambda_{\min}(D)},
\]

\[
\alpha_{\rm SDPI}:=\frac{1}{\lambda_{\min}(S_V)}=\|T^{-1/2}P_VT^{-1/2}\|,\qquad
\alpha:=\|D_A^{-1}\|\ \ (D_A:=D-C^*A^{-1}C=S_V),
\]

\[
c_*:=\frac{\kappa n'^2}{W}=\frac{\|D^{-1/2}X\|^2}{\|X\|^2}\quad(X:=C^*A^{-1/2}\ne0),\qquad c_*:=0\text{ if }X=0 .
\]

The block-form coefficient used by the sharp Gram lemma is `alpha=alpha_SDPI` (the Schur complement), **not** `alpha_D`. The two differ whenever `C!=0`; this distinction is the source of the seed "sufficient vs conservative" tension. We write `A_D` for a fibre-margin constant (`alpha_D<=A_D`) to avoid the `a_0` collision with the lattice spacing `frak a_0` in `ell=n_0 frak a_0`. `W` is the dimensionless weighted coherence `n'^2 Lambda` (`Lambda=||C^*A^{-1/2}||^2`); the normalized weighted ratio of the coherence audit is `R_w=W` up to the stated normalization, so `(W)` is `W<=K_W`.

**Automatic bounds.** `0<=T<=c_0 I` with `c_0=|X'|/n'^4=(M/n')^4=(L/n)^4` gives `lambda_max(D)<=c_0`; `0<=I-P'_x<=I` makes the abstract S2 case `D=n'^2>c_0` unrealizable for any fixed `c_0`. In the Schur complement, `S_V=D^{1/2}(I-M)D^{1/2}` with `M=D^{-1/2}C^*A^{-1}CD^{-1/2}` and `||M||=kappa`.

---

## 2. Three-way classification theorem (C06-L7)

### 2.1 Sufficient transport (`PROVED`, exact algebra)

**Proposition 2.1.** On every finite torus with `D>0`:

\[
\frac{W}{c_0 n'^2}\ \le\ \kappa\ \le\ \frac{\alpha_D W}{n'^2}.
\tag{2.1}
\]

*Proof.* Let `X=C^*A^{-1/2}` and `Y=D^{-1/2}X`. Then `W=n'^2||X||^2`, `kappa=||Y||^2`; `lambda_min(D)I<=D<=lambda_max(D)I` gives `n'^2 lambda_min(D)||Y||^2<=W<=n'^2 lambda_max(D)||Y||^2`, i.e. `n'^2 lambda_min(D) kappa<=W<=n'^2 lambda_max(D) kappa`; rearrange and use `lambda_max(D)<=c_0`. ∎

**Corollary 2.2 (transport constants).** Assume at a dyadic step `n'=n_j=2n_{j-1}` (`n_{j-1}>=2`):
`(F) alpha_{D,j}<=A_D` and `(W) W_j<=K_W`. Then

\[
\kappa_j\le \frac{A_DK_W}{n_j^2}=\frac{A_DK_W}{4n_{j-1}^2}\le \frac{A_DK_W}{8n_{j-1}}=\frac{K_1}{n_{j-1}},\qquad K_1:=\frac{A_DK_W}{8}.
\tag{2.2}
\]

The last inequality is `n_{j-1}>=2`. If `(S) alpha_{SDPI,j}<=u-m` also holds, then `alpha_{D,j}<=alpha_{SDPI,j}<=u-m` (Theorem 2.4), so `(F)` holds with `A_D=u-m` and one may use the sharper `K_1=min(A_D,u-m)K_W/8`.

### 2.2 Not necessary: hidden channel and sharp replacement `c_*` (`PROVED`)

**Proposition 2.3.** With `X=C^*A^{-1/2}`, `kappa=||D^{-1/2}X||^2`, `W=n'^2||X||^2`, and `X!=0`:

\[
\kappa=\frac{c_*W}{n'^2},\qquad \frac{1}{\lambda_{\max}(D)}\ \le\ c_*\ \le\ \alpha_D=\frac{1}{\lambda_{\min}(D)}.
\tag{2.3}
\]

Moreover, for any class of positive block systems, the uniform implication `(W) => M2` (that is, `W<=K_W => kappa<=K_1/n'^2` with constants independent of the system) holds **if and only if** `sup c_*<infinity` over the class (with `c_*=0` when `W=0`, where `kappa=0` automatically). In particular `sup alpha_D<infinity` is sufficient but **not necessary**.

*Proof.* Write `X` in a singular-value decomposition; `kappa=||D^{-1/2}X||^2=tr(X^*D^{-1}X)`. For every unit vector `v`, `(1/lambda_max(D))||Xv||^2<=||D^{-1/2}Xv||^2<=alpha_D||Xv||^2`; taking the supremum over `v` gives `(1/lambda_max(D))||X||^2<=kappa<=alpha_D||X||^2`, i.e. (2.3). The equivalence is now immediate from `kappa=c_*W/n'^2`. ∎

**Exact non-necessity witness (admissible block).** Let `n'=4`, `A=1`, `C=(1/n')|e_1><e_1|` (so `C^*` has one nonzero channel), `D=diag(1,eps)`. Then `W=n'^2*(1/n'^2)=1`, `kappa=C^2/(A*1)=1/n'^2=1/16`, `c_*=kappa n'^2/W=1=1/lambda_max(D)`, and `alpha_D=1/eps -> infinity` as `eps->0`; `D<=c_0 I` with `c_0=1`. All of `W`, `kappa`, `c_*` are independent of `eps`. The second (hidden) channel lies in `ker X`; it contributes nothing to `(W)` or `kappa` but drives `alpha_D` to infinity. The local product `SU(2)xZ2` hidden-layer measure gives the same qualitative mechanism in a local, reflection-positive, gauge-invariant, finite-range gauge Gibbs class (with `alpha_D->infinity`, `W`,`kappa` unchanged; `COUNTEREXAMPLE` in that non-Wilson class only).

**Exact correction to the "iff".** The seed statement "`(W)<=>M2` iff `sup alpha_D<infinity`" is replaced by: uniform `(W)=>M2` iff `sup c_*<infinity`; equivalently the smallest constant in `kappa<=c W/n'^2` over a class is `sup c_*`. For the actual block class, the true irreducible input is simply `kappa<=K_1/n_{j-1}` (or `K_1/n_{j-1}^2`), not a bound on `alpha_D`.

### 2.3 SDPI/Schur threshold: strictly conservative bracket (`PROVED`)

**Theorem 2.4.** On every finite torus with `D>0` and `||M||=kappa<1`:

\[
\alpha_D\ \le\ \alpha_{\rm SDPI}\ \le\ \frac{\alpha_D}{1-\kappa},\qquad
\alpha_{\rm SDPI}:=\frac{1}{\lambda_{\min}(S_V)}.
\tag{2.4}
\]

*Proof.* `S_V=D^{1/2}(I-M)D^{1/2}` and `0<=(1-kappa)I<=I-M<=I` in the Loewner order. Hence `(1-kappa)D <= S_V <= D`, so `(1-kappa)lambda_min(D)<=lambda_min(S_V)<=lambda_min(D)`; invert and use `alpha_D=1/lambda_min(D)`. ∎

**Sharpness and strict separation.** For `T_c=[[1,c],[c,1]]` (`0<=c<1`), `A=D=1`, `C=c`:

\[
\lambda_{\min}(D)=1,\quad \alpha_D=1,\quad \kappa=c^2,\quad S_V=1-c^2,\quad \alpha_{\rm SDPI}=\frac{1}{1-c^2}=\frac{\alpha_D}{1-\kappa}.
\]

The upper bracket is attained with equality for every `c in (0,1)`; the lower edge `alpha_D<=alpha_SDPI` is strict for `c>0`. At `c=99/100`, `alpha_D=1` while `alpha_SDPI=10000/199=50.25...`; as `c->1`, `alpha_D` stays `1` and `alpha_SDPI` diverges. Thus fibre margin alone cannot bound the SDPI threshold. The quoted 2D Z2 `4x2` benchmark gives a strict separation in the opposite direction on `alpha_D` (`lambda_min(D)` rises from `1` to `4/3`, so `alpha_D` falls to `3/4`, while the exact Schur threshold stays `1`; `alpha_D<alpha_SDPI`, `NUMERICAL` seed).

**Corollary 2.5 (redundancy and sharper consumer constant).** Along a dyadic tower, if `(S) alpha_{SDPI,j}<=u-m` (`m>0`) holds on every rung, then `(F)` holds with `A_D=u-m`, and the Consumer Theorem below is valid with assumption (1) omitted and

\[
K_1=\frac{(u-m)K_W}{8}\ \le\ \frac{A_DK_W}{8}.
\tag{2.5}
\]

*Proof.* Apply Theorem 2.4: `alpha_D<=alpha_SDPI<=u-m`. If `A_D` is retained as an explicit bound, use `min(A_D,u-m)` in (2.2). ∎

### 2.4 Classification table

| Question | Answer | Label | Exact statement / witness |
|---|---|---|---|
| Is `alpha_D` sufficient for the SDPI/Gram chain? | Only **jointly** with `(W)` and `(S),(B)`; alone it bounds nothing in SDPI | `PROVED` | `(F)+(W) => kappa<=A_DK_W/n'^2`; `alpha_D=1, alpha_SDPI->infinity` at `T_c` |
| Is `alpha_D` necessary for `kappa`/M2? | **No** | `PROVED` + `COUNTEREXAMPLE` (model) | hidden channel `D=diag(1,eps)`: `alpha_D=1/eps->infinity`, `W=1`, `kappa=1/n'^2`; sharp `c_*` |
| Is `alpha_D` conservative for the Schur threshold? | **Yes, strictly**; implied by `(S)`, cannot replace `(S)` | `PROVED` | `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)`, equality on `T_c` |
| Does `alpha_D`/`D_block` feed Wall-I or existence? | **No edge** | `PROVED` DAG separation + `PROVED-CONDITIONAL` chain | DAG in §3; Wall-I `(B_*)` and `I1,I2,E` do not consume `alpha_D` |
| Actual 4D SU(2) Wilson uniform `alpha_D`, `(W)`, `(S)`, `(B)` | Unknown | `OPEN` | §4 register |

---

## 3. Consumer DAG: accepted results to Wall-I / Wall-II / existence

### 3.1 Exact edge table

| Edge | Consumer input(s) | Exact output / constant | Label | Missing for actual Wilson |
|---|---|---|---|---|
| E1 sandwich | `T=[[A,C],[C*,D]]`, `0<=T<=c_0I` | `W/(c_0n'^2)<=kappa<=alpha_D W/n'^2` | `PROVED` | - (finite algebra) |
| E2 fibre + weighted transport | `(F) alpha_D<=A_D`, `(W) W<=K_W` | `kappa<=A_DK_W/(4n_{j-1}^2)<=K_1/n_{j-1}`, `K_1=A_DK_W/8` | `PROVED` algebra; `PROVED-CONDITIONAL` for Wilson | `(F)`, `(W)` |
| E2' coherence transport | `R_coh<=Cn'^3`, `(F) alpha_D<=A_D` | `kappa<=A_D C/n'=A_D C/(2n_{j-1})`; `C=2`: `K_1=A_D`; `C=1` (gapped): `K_1=A_D/2` | `PROVED-CONDITIONAL` | `(F)`; `C=2` proved, `C=1` residual lemma |
| E2'' SDPI redundancy | `(S) alpha_SDPI<=u-m` | `alpha_D<=u-m`; `K_1=min(A_D,u-m)K_W/8` | `PROVED` algebra | `(S)` |
| E3 sharp block | positive block `T` | `delta^2<=alpha beta kappa`, `alpha=alpha_SDPI`, `beta=beta_0/(1-kappa)` | `PROVED` | - |
| E4 sharp Gram frontier | `alpha<=u-m`, `beta_0<=1+K_0/n`, `kappa<=K_1/n`, `n>K_1` | `C_B^*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`, `r=u/m>1`; `n(C_B^*-1)=K_inf+r(K_0+K_1)K_1/(n-K_1)`, `K_inf=K_0+rK_1` | `PROVED` algebra | - (then E2, E5 inputs) |
| E5 optimized margin + product | `u=1+a+m`, `alpha<=1+a` | `K_1^*=n_0(1-a)^2/[4(1+a)]` (`0<=a<1`); boundary `m=1-a,u=2,varpi_max=(1/2)exp[-(2/n_0)(K_0+2K_1/(1-a))]`; interior `m^*=(c'+sqrt(c'^2+4c'u_0))/2`, `c'=2K_1u_0/n_0`, `u_0=1+a`, `varpi_max=(1/u^*)exp[-2K_0/n_0-m^*/u_0]`; `logGamma_k<=2K_inf/n_0+8rK_1^2/(3n_0^2)` (`n_0>=2K_1`) | `PROVED` algebra | - |
| E6 Cor. 102 | `(H1)` + `S(n_j,n_{j-1};C_{A,j},C_{B,j})`, `C_{A,j}<=C_A`, `prod_{i=j}^k C_{B,i}<=Gamma` | `BP(n_k,varpi)` with `varpi=min(1/2,1/C_A)/Gamma` | `PROVED-CONDITIONAL` | `(H1)` (`BP(n_0,1/2)`), uniform `C_A,Gamma` |
| E7 repaired gap | `BP(n_k,varpi)` + Def.-44 limit + regularity + nontriviality | `m_*^{imp}=varpi/(16e^2 ell)`, `ell=n_0 frak a_0`; standard route `m_*=16varpi/(625e^2 ell)` | `PROVED-CONDITIONAL` | `Def44_limit`, `ThmAprime_regularity`, `nontriviality`, `boundedZ_AC` |
| E8 Wall-I | - | `E <=> (B_*)`: `theta_N^{cub}(s)<=e^{x_*}-1`, `x_*` root of `2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)=2/137` | `PROVED-CONDITIONAL` / `QUOTE` | `(B_*)`, `FVC`, `R47`, `R_F1` |
| E9 cross-wall | Wall-I `E`; Wall-II `BP/(H2)` | `SC-W` (single-slice/spatial Schur bounds at all scales and intermediate laws); `FT-W` (finite-box thermal/multiplicity/unique-vacuum trace) | `OPEN` | `SC-W`, `FT-W` |
| E10 existence | `I1`, `I2`, `E` | `I1->OPE`; `I2->FT->WARD`; `E->E4`, `E+I2->E1S->WIGHT` | `PROVED-CONDITIONAL` | `I1`, `I2`, `E`, plus source-reading gates of §4 |

### 3.2 Consumer graph (arrows = "is input to")

```
 C06 accepted outputs                         Wall-II consumer (continuum branch)
 --------------------                         ----------------------------------
 sandwich (E1) ──┬──► kappa upper ──┐
 (F) alpha_D<=A_D ┤                  │
 (W) W<=K_W ──────┘                  ▼
                          E2: kappa<=K_1/n_{j-1}, K_1=A_D K_W/8
 (S) alpha_SDPI<=u-m ──┬──► (implies alpha_D<=u-m; sharper K_1=(u-m)K_W/8)
 (B) beta_0<=1+K_0/n ──┤
 (H1) BP(n_0,1/2) ─────┤
                       ▼
             E3+E4 sharp Gram frontier C_B^*(n)
                       ▼
             E5 optimized margin + dyadic product Gamma_k
                       ▼
             E6 Cor. 102: BP(n_k, varpi), varpi=min(1/2,1/C_A)/Gamma_k
                       ▼
             E7 repaired gap m_*^{imp}=varpi/(16e^2 ell)     [actual-Wilson OPEN]

 Wall-I (separate, no fibre-margin input)     Constructive existence (separate)
 ---------------------------------------     ---------------------------------
 E <=> FVC <=> (B_*)  [OPEN]                 I1 -> OPE; I2 -> FT -> WARD;
   ▲ SC-W (OPEN)         ▼ FT-W (OPEN)       E -> E4; E+I2 -> E1S -> WIGHT
   └──────── no edge fibre margin ────────┘  [I1,I2,E OPEN; no fibre-margin edge]

 Alternative coherence route: R_coh<=C n'^3 + (F) => kappa<=A_D C/n' => K_1=A_D C/2
 (proved C=2: K_1=A_D; C=1 after residual lemma: K_1=A_D/2; weaker than A_D K_W/8)
```

The machine-checked table in `checks.py` §D contains 37 nodes and 36 directed edges and verifies: acyclicity (topological order covers all nodes); every `PROVED` node has no missing hypothesis; every `PROVED-CONDITIONAL`/`OPEN` node names at least one; no actual-Wilson node is labelled `PROVED`; fibre margin reaches the Wall-II gap; `(S)` reaches `(F)` but `(F)` does not reach `(S)`; fibre margin/`W`/`D_block` have no path to `WallI_E`, `WallI_Bstar`, or `I1,I2,E,OPE,WARD,WIGHT`; and all 23 gates of the required register set appear as missing hypotheses.

### 3.3 Certified numerical walk-through (exact rational/interval)

Take the seed sample `n_0=2`, `a=0` (`u_0=1`), `u=2`, `K_0=0`, `A_D=2`, `K_W=1`. Then:

- `K_1=A_DK_W/8=1/4`; `K_1^*=n_0(1-a)^2/[4(1+a)]=1/2`; `K_1<K_1^*` so the boundary branch applies: `m=1-a=1`, `u=2`, `r=u/m=2`, `K_inf=K_0+rK_1=1/2`.
- `logGamma_k<=2K_inf/n_0+8rK_1^2/(3n_0^2)=1/2+1/12=7/12`.
- Rigorous rational interval: with `S_40=sum_{j=0}^{40}(7/12)^j/j!`, Lagrange remainder gives `S_40<e^{7/12}<S_40+3(7/12)^{41}/41!`, i.e. `1.7920015...<=Gamma<=...<=1.792002`. Hence `1/(2 Gam_hi) < varpi < 1/(2 Gam_lo)` gives **`0.2790175 < varpi < 0.2790177`**, more precisely `varpi=0.2790175986...`.
- With `ell=n_0 frak a_0=1` (`frak a_0=1/2`): `m_*^{imp}=varpi/(16e^2 ell)=0.0023600...>0`; standard `m_*=16varpi/(625e^2 ell)` is smaller by factor `256/625=0.4096`.
- Finite dyadic product `prod_{j=1}^{40} C_{B,j}` with `C_{B,j}=C_B^*(2^{j-1}n_0)` is `< S_40 < e^{7/12}` (exact `Fraction` comparison).
- Other certified branch values: at `K_1=K_1^*=1/2`, `varpi_max=e^{-1}/2=0.1839397...`; at `K_1=1` (interior), `m^*=phi=(1+sqrt5)/2`, `u^*=phi^2`, `K_inf=phi`, `varpi_max=e^{-phi}/phi^2=0.0757393...`.

---

## 4. Exact missing-hypothesis register (every missing hypothesis named)

All gates below are for actual finite-`beta` 4D SU(2) Wilson along the dyadic/weak-coupling tower and for every intermediate non-Wilson block law unless stated; all are `OPEN` unless labelled otherwise.

### 4.1 Wall-II SDPI/Gram inputs (`(M1)-(M4)` of the SDPI-Gram audit)

| Gate | Exact statement | Consumer edge | Status / known partial results |
|---|---|---|---|
| `(F)` / C06-L1 | `alpha_{D,j}<=A_D<infinity`, i.e. `lambda_min(D_block,j)>=1/A_D>0`, uniformly on every rung and every intermediate law | E2 (only jointly with `(W)`), E2' | `OPEN`; local `SU(2)xZ2` hidden-layer `COUNTEREXAMPLE` only shows locality+RP+gauge invariance insufficient; `alpha_D` is not necessary (Prop. 2.3) |
| `(W)` / C06 weighted | `W_j=n_j'^2||C_j^*A_j^{-1/2}||^2<=K_W<infinity` uniformly | E2, E2', E5 | `OPEN`; 4-star `K_W>=1` (`PROVED` model); `K_W=1` conditional on residual coherence lemma + `L<=1/n'`; actual Wilson `OPEN` |
| `(S)` / C06-L3/L7 | `alpha_{SDPI,j}<=u-m`, `m>0`, `u>=1/2`, uniformly (equivalent `(M3)` on the Schur/SDPI coefficient `alpha`, not `alpha_D`) | E2'', E4, E6 | `OPEN`; at `beta_W=0`, `alpha(0)>=n/(n+1)->1`, so `C_A^0=1` cannot satisfy `alpha<=1-m`; must take `u=1+a+m` with `a>=0`/`C_A^0=1+m`. Top Wilson step has `alpha<=1+O(beta_W)` (`QUOTE`); `C_A^0=1` needs `alpha<=1-c/n` (`OPEN`) |
| `(B)`=`(M1)` | `beta_{0,j}<=1+K_0/n_{j-1}`, `beta_0:=||A^{-1/2}B_cA^{-1/2}||=sup_{g in H_c}E^c(g)/E'(Jg)` | E4, E5 | `OPEN`; `K_0=0` at `beta_W=0`; dense-cover trials give positive `O(beta_W^2/n^2)` (summable); first possible positive `O(beta_W^4)` open |
| `(M2)` | uniform leakage `kappa_j<=K_1/n_{j-1}^2` (needed for the `C_A^0=1` margin branch) or `kappa_j<=K_1/n_{j-1}` (sufficient for the fixed-margin/Proposition 3 branch) | E2 -> E4 | `OPEN` for Wilson; supplied by `(F)+(W)` at the weaker `K_1/n` scale; the `1/n^2` scale is unproved |
| `(M4)` | uniformity of `(M1)-(M3)` over all intermediate non-Wilson laws `mu^{(j)}` (`0<j<k`) and the weak-coupling tuning, uniformly in torus volume | E5 -> E6 | `OPEN`; strong-coupling `C_B=1+18 beta_W+O(...)` is scale-independent and iterates to `(1+18 beta_W)^k`, failing `C_B<=1+K/n` once `n>K/(18 beta_W)`; quoted v7 Remark 123 gives only the top Wilson step |
| `(H1)` | `BP(n_0,1/2)` on the base coarse law | E6 | `PROVED-CONDITIONAL`/`QUOTE` (Cor. 166 under its printed hypotheses); actual Wilson base input `OPEN` as a theorem unless Cor. 166 hypotheses invoked |
| `Def44_limit`, `ThmAprime_regularity`, `nontriviality`, `boundedZ_AC`, `BP(n_k,varpi)` | diagonal Def.-44 limit, regularity, nontriviality, bounded-`Z`/AC, and diagonal `BP` at target `varpi` | E7 | `OPEN` for actual Wilson; repaired Theorem A'/B2 yields `m_*^{imp}=varpi/(16e^2 ell)` conditionally on these |

### 4.2 Wall-I, cross-wall, and constructive-existence gates

| Gate | Exact statement | Consumer edge | Status |
|---|---|---|---|
| `(B_*)` | `exists s in 2M_B N, K: theta_N^{cub}(s):=Tr(T_{(2S_N)^3}^{S_N})-1<=e^{x_*}-1` for all `N>=K`, `S_N=sL^N`, `x_*` the root of `2 sum_{i=0}^3 2^{3-i} log(1+(e^{3^i x}-1)^2)=2/137` (`x_*=0.002711571818...`) | E8 (`E<=>(B_*)`) | `OPEN`; no fibre-margin input |
| FVC package | two-time purity `sum_i w_i[2 log(1+theta_i(ell_0))-log(1+theta_i(2ell_0))]<=2/137`, `w=(8,4,2,1)`; dyadic box `2^j ell_0`, `j>=12` | E8 | `PROVED-CONDITIONAL` on `(B_*)` |
| `SC-W` | along common Smith/One-Cube tuning, for every dyadic level and intermediate law, single-slice spatial fibre bound `alpha_j<=C_A-m` and Schur coefficients `beta_j-1=O(1/n_j)`, `delta_j^2=O(1/n_j)` uniform (or equivalent split with bounded products) | E9 | `OPEN`; `E=>H2` fails in constrained pure-link class |
| `FT-W` | exists `ell_0,K`, shorter time `t_*<ell_0`, `m>0`, uniform `Theta<infinity` with gap `>=m` and `z_i(t_*) Theta<=` on the four transverse tori for all `N>=K` (or `D_N(h;ell_0)<=2/137` directly) | E9 | `OPEN`; `H2+BP_loc=>E` fails in constrained classes |
| `R47`, `R_F1` | Remark 4.7 reading sweep; Lemma 4.34 F14 F1/F4 tail readings | E8/E10 | `OPEN` source-reading residuals |
| `R_B5P, R_CH2, R_TR2, R_BIRTH, R_EXT, R_WALK, R_REFINV, R_FRAMEE1` | §§5-6 source/marked-construction gates and frame-E1 extras | E10 | `OPEN` |
| `I1` | joining-scale history-weighted local-norm conditional expectation of born coefficients | E10 (`I1->OPE`) | `OPEN` |
| `I2` | increment-birth bound `(IB)` / OPE of residual `R_nu` with coincident subtractions | E10 (`I2->FT->WARD`) | `OPEN` |
| `E` | Hypothesis 10.16 / mass-gap seed | E10 (`E->E4`, `E+I2->E1S->WIGHT`) | `OPEN`; no edge from fibre margin or from formal-only packages |

### 4.3 What fibre margin does **not** need to supply

Fibre margin is **not** a consumer input to E8/E9/E10: Wall-I's `(B_*)` involves only transfer traces on four transverse tori; the existence gates `I1,I2,E` involve UV/OPE/thermal/multiplicity data unrelated to `D_block`. Cross-wall edges `SC-W` (from Wall-I) and `FT-W` (from Wall-II) are separate Wilson-specific statements and do not proceed through `alpha_D` either. Thus the answer to C06-L7 "sufficient, necessary, or only conservative?" is: **jointly sufficient with `(W)` for `kappa`/M2 transport; not necessary (sharp replacement `c_*`); strictly conservative for the SDPI threshold and redundant once `(S)` is assumed; irrelevant to Wall-I and constructive existence.**

---

## 5. Errata and consumer corrections

| # | Seed statement / issue | Correction | Label |
|---|---|---|---|
| M1 | Seed consumer sample: `varpi>=0.279018` | Exact `varpi=(1/2)e^{-7/12}=0.2790175986...`; rigorous `0.2790175<varpi<0.2790177`, so `0.279017<varpi<0.279018`. The inherited check uses the 40-term Taylor partial sum `s_40` as "Gamma_upper", but `s_40<e^{7/12}`; `0.5/s_40` is an upper bound on `varpi`. Adding the Lagrange remainder `3(7/12)^{41}/41!` gives a certified lower bound; `varpi>0.279017` survives and is what consumers should use. | `PROVED` exact interval; consumer erratum |
| M2 | Notation `a_0` used both for fibre-margin bound (`alpha_D<=a_0`) and lattice spacing (`ell=n_0 a_0`) in the same theorem | Rename fibre bound `A_D`; write `ell=n_0 frak a_0` for lattice spacing. Prevents an erroneous substitution `ell=n_0 A_D`. | Notation erratum |
| M3 | Consumer Theorem assumes (1) fibre margin `alpha_D<=a_0`, (2) `W<=K_W`, (3) `alpha_SDPI<=u-m`, (4) `beta_0<=1+K_0/n` and sets `K_1=a_0K_W/8` | Since `alpha_D<=alpha_SDPI<=u-m` (Thm 2.4), (3) implies (1); `(F)` is redundant and `K_1=min(A_D,u-m)K_W/8<= (u-m)K_W/8` is valid using only (2),(3),(4). | `PROVED` sharpening |
| M4 | Seed Cor. 2.2(c): uniform `(W)=>M2` iff `sup alpha_D<infinity` | Correct criterion is `sup c_*<infinity` with `c_*=kappa n'^2/W`; `sup alpha_D<infinity` is sufficient, not necessary (hidden-channel witness). Cross-validates the separate theory lane's correction. | `PROVED` erratum |
| M5 | S1 scalar family `A=1,C=1/n',D=1/n'^2` presented with `c0=1` | `lambda_max(T)=1+1/n'^2>1=c0`, so `T<=c0I` requires `c0>=1+1/n'^2`; the upper sandwich edge `kappa=alpha_DW/n'^2` is still exact, the lower edge at `c0=1` is not admissible. S2 (`D=n'^2`) is non-realizable for fixed `c0` because `0<=T<=c0I` forces `D<=c0I`. | `PROVED` admissibility flag |
| M6 | Coherence-route transport quoted as `K_2=alpha_D C/2`/`kappa<=alpha_D/n_{j-1}` | Explicit step: `n'=2n_{j-1}`, `kappa<=alpha_D C/n'=alpha_D C/(2n_{j-1})`; proved `C=2` gives `K_1=alpha_D`; only after the residual coherence lemma (`C=1`) does `K_1=alpha_D/2` hold; weighted route `K_1=A_DK_W/8` is sharper (`K_W=1`: factor 4 over `C=1`, 8 over `C=2`). | `PROVED-CONDITIONAL` clarification |

---

## 6. Exact checks and reproducibility

`checks.py` (pure Python 3 stdlib, deterministic, no network, no external packages) writes `checks.log`: **138 PASS / 0 FAIL**, exit 0.

- **§A block algebra and classification (58 checks):** exact two-channel identities for four parameter sets (`W`, `kappa`, `alpha_D`, `c_*` interval, `S_V>0`, `alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)`); S1 blocks for `n'=2,4,8,16` with `lambda_max(T)=1+1/n'^2` and admissibility flag; S2 non-realizability; hidden-channel non-necessity witness (`W=1`, `kappa=1/16`, `c_*=1`, `alpha_D=1000`); scalar extremizer `T_c` at `c=0,1/2,3/4,9/10,99/100` with equality in the upper bracket and `alpha_SDPI(99/100)=10000/199>50` while `alpha_D=1`; quoted 2D Z2 separation.
- **§B consumer chain constants (17 checks):** rational interval `Gam_lo<e^{7/12}<Gam_hi` with width `<1e-40` and Lagrange remainder; `Gamma<=1.792002`, `>1.792001`; `0.2790175<varpi<0.2790177`; explicit falsehood of `varpi>=0.279018`; finite dyadic product for `k=1..40` `< Gam_lo`; monotonicity of `C_B^*(n)` at `n=2,4,8`; boundary `e^{-1}/2=0.1839397...`; interior `K_1=1` Fibonacci branch `phi^2=phi+1`, `1+1/phi=phi`, `varpi=e^{-phi}/phi^2=0.0757393...`; standard/repaired gap ratio `256/625`; sample `m_*^{imp}>0`; redundancy `(S)=>K_1=1/8<K_1=1/4`; coherence-route comparison constants.
- **§C Wall-I root (3 checks):** high-precision bisection (`70` digits) verifies `x_*=0.002711571818` to 12 decimals and residual `<1e-50`; `q_max=3416/3425<1`.
- **§D DAG integrity (60 checks):** 37 nodes / 36 edges; all endpoints exist; no self-loops; acyclicity (Kahn topological order covers all nodes); `PROVED` nodes have empty missing tuple; `PROVED-CONDITIONAL`/`OPEN` nodes have nonempty missing tuple; actual-Wilson nodes never `PROVED`; reachability: fibre margin reaches Wall-II gap, `(S)` reaches `(F)`, `(F)` does not reach `(S)`, fibre margin/`W`/sandwich do not reach Wall-I or existence gates, Wall-I does not reach Wall-II; register covers all 23 required gates; negative/tamper controls: branch detector rejects `K_1=5/8>K_1^*=1/2`, tampered upper bound `kappa<=(1/16)W/n'^2` fails on `kappa=1/16`.

Run from the report directory: `python3 checks.py > checks.log` (exit 0).

---

## 7. Ledger move and remaining OPEN items

**C06-L7 (moved).** Before: `OPEN` ("is fibre margin sufficient, necessary, or only conservative?"). After: line-locked three-way classification with proofs and exact witnesses: jointly sufficient with `(W)` for `kappa`/M2 transport (`K_1=A_DK_W/8`); not necessary (hidden channel; sharp `c_*`, uniform `(W)=>M2` iff `sup c_*<infinity`); strictly conservative for SDPI (`alpha_D<=alpha_SDPI<=alpha_D/(1-kappa)`, sharp `T_c`, redundant given `(S)` with sharper `K_1=min(A_D,u-m)K_W/8`); no consumer edge to Wall-I or constructive existence.

**C06-L8 (consumer-side cut).** Exact missing-hypothesis register in §4 with 26 named gate tokens (23-gate required set), each tied to its consumer edge and exact constant; no unnamed gap remains on the fibre-margin consumer branch. Wall-II actual-Wilson inputs `(F),(W),(S),(B),(M2),(M4),(H1)`, endpoint hypotheses, and all Wall-I/cross-wall/existence gates are `OPEN`.

**Next-wave attacks (ranked, with exact targets).**
1. Prove or refute `(M1)` (`beta_0<=1+K_0/n`) at the first uncomputed positive order `O(beta_W^4)` for all coarse gauge-invariant `g`, uniformly in `n` and along intermediate laws (`(M4)`); a scale-independent positive `O(beta_W^4)` term would obstruct the `C_B<=1+K/n` summability budget, while `O(beta_W^4/n)` is summable.
2. Prove `alpha_SDPI<=u-m` (`(S)`) with fixed `u=1+a+m`, `a>=0`, at weak coupling and all intermediate laws, or find a Wilson-specific obstruction; `C_A^0=1` is ruled out by `alpha(0)>=n/(n+1)->1`.
3. Prove `(W)` (`W<=K_W`) for actual Wilson or replace it with the proved `R_coh<=2n'^3` route (`K_1=A_D`, 8x weaker than `K_W=1`) and isolate the residual coherence lemma (`C=1`).
4. For exact `(W)<=>M2`, prove the uniform `c_*<=C` bound directly on the actual Wilson block tower (weaker than uniform `alpha_D` and not implied by it), or exhibit a Wilson block sequence with `alpha_D->infinity` on `ker X`-like hidden channels; note the local `SU(2)xZ2` counterexample does not transfer to actual SU(2) Wilson.
5. Cross-wall: prove `SC-W` (single-slice/spatial fibre+Schur bounds at all scales) or `FT-W` (finite-box thermal/multiplicity+unique-vacuum trace bound); neither follows from `alpha_D`, transfer purity, RP, `BP_loc`, or `(H2)` alone.

**Scope reminder.** No statement in this report is a proof of any actual 4D SU(2) Wilson estimate or of a mass gap. All model-class, finite-block, and conditional results are labelled as such; Clay remains open.

---

### Credits and inputs (read-only)

Seed inputs (descriptive): the fibre-margin campaign report (sandwich Theorem 2.1/Cor. 2.2, hidden-layer `SU(2)xZ2` decay `<=48rn'^4(1-tanh beta_2)<=96rn'^4e^{-2beta_2}`, product-Gaussian `D_block` spectra, Consumer Theorem 5.1 sample constants); the coherence/fibre audit (cross-`A` Gram, 4-star `R_w`, `K_W>=1`, S2 non-realizability, `alpha_D<alpha_SDPI` in 2D Z2, coherence transport `C=2`); the layered hidden-holonomy separator report (scope discipline, `BP_loc` vs global hidden modes); the sharp block-lemma / Gram-margin report (`delta^2<=alpha beta kappa`, `C_B^*(n)`, `K_1^*`, dyadic product); the Wall-equivalence audit (`E<=>(B_*)`, `x_*`, `SC-W`, `FT-W`, class separators); the SDPI-Gram verdict and close notes (`alpha,beta,delta` orders, `(M1)-(M4)`, `C_A^0=1` obstruction, dense-cover `O(beta_W^2/n^2)` excess); the existence-chain audit (`I1`, `I2`, `E`, `R47`, `R_F1`, source gates, no formal-package edge); and the campaign ledger/lane board. No external material copied; no unlicensed repository material used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
