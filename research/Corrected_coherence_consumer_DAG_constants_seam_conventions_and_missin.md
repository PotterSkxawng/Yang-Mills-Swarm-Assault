# Corrected Coherence Consumer DAG: Exact Constants, Seam Conventions, and Missing Wilson Inputs

## Summary card

- **Scope:** exact Hilbert-space/block algebra, certified exact arithmetic, and product-Gaussian/product-law testbed theorems feeding the conditional block-spin mass-gap chain. The sharp `R_coh<=n'^3` (`C=1`) theorem and the sharp weighted constant `K_W^*=2` are non-gauge testbed results; they are **not** actual 4D SU(2) Wilson theorems. Every actual-Wilson input remains open.
- **What this note corrects:** replaces stale constants in the previous coherence consumer map with the sharp weighted testbed constant `K_W^*=2`, the exact weighted transport coefficient `alpha_D*K_W/4` and its tight `1/n` conversion `alpha_D*K_W/8`, a pinned SITE/BASE seam convention (`64` vs `96` leading constants, differing by `32(n'-1)^3`), an explicit reconciliation between the exact scalar-extremizer Gram closure and the looser sufficient Prop. 3 closure (price/budget), and a withdrawn fair-bit scope witness whose quoted `3/2` value came from subtracting the coarse function instead of its coarse projection.
- **One-line result:** coherence feeds only the block-spin/SDPI branch and, even there, remains conditional on named open actual-Wilson hypotheses; no coherence result supplies an input to the thermal finite-box route or to constructive existence/OS.

## 1. Transport theorem and two normalizations (exact algebra)

Let `n'=2*n_{j-1}` be the fine cube side at a dyadic split, `T=n'^{-4} sum_x R_x=[[A,C],[C^*,D]]` with `A,D` positive, `w_x=P P'_x Jg`, `D_coh=sum||w_x||^2`, `A(g)=n'^{-4}sum||R_x Jg||^2`, `L(g)=D_coh/(n'^4 A(g)) in [0,1]`, `kappa=||A^{-1/2} C D^{-1} C^* A^{-1/2}||`, `tau=||D||`, `alpha_D=||D^{-1}||`. Then

    W_op = R_coh * L / n'^4,          R_w = n'^2 * W_op = R_coh * L / n'^2,
    W_op / tau <= kappa <= alpha_D * W_op.

`W_op` is the operator norm; `R_w` is the scaled weighted coherence used by `(W)_K: R_w<=K`. Consequences:

- Diagonal coherence `(WC)_C: R_coh<=C_R n'^3` gives `W_op<=C_R/n'`, hence `kappa<=alpha_D C_R/n'=(alpha_D C_R/2)/n_{j-1}`; set `K_1=k_kappa=alpha_D C_R/2`.
- Weighted `(W)_K: R_w<=K` gives `W_op<=K/n'^2`, hence `kappa<=alpha_D K/n'^2=(alpha_D K/4)/n_{j-1}^2`; set `K_1^(2)=k_quad=alpha_D K/4`. For `n_{j-1}>=2`, the tight linear coefficient is `alpha_D K/8`; `alpha_D K/4` is the natural `n^{-2}` coefficient.
- Scalar blocks show neither factor is removable: `T=[[1,1/n'],[1/n',2/n'^2]]` has `W_op=1/n'^2`, `kappa=1/2`, `alpha_D=n'^2/2` (weighted coherence alone cannot give M2 without a uniform `alpha_D`); `T=[[1,1],[1,n'^2]]` has `kappa=1/n'^2`, `W_op=1`, `tau=n'^2`, `alpha_D=1/n'^2` (M2 alone cannot give weighted coherence without a `tau` bound).
- Quantifier caution: the identities hold on the full mean-zero coarse space. If actual-Wilson coherence is assumed only on gauge-invariant coarse functions, `kappa` must be read as the compression to that subspace, or the coherence hypothesis extended to all mean-zero coarse functions.

Testbed values: product-Gaussian `C_R=1`, `K_W^*=2`, and `alpha_D=1` give diagonal `K_1=1/2`, `kappa<=1/n'=1/(2n_{j-1})`, and weighted `K_1^(2)=1/2`, `kappa<=2/n'^2=1/(2n_{j-1}^2)`, tight linear coefficient `1/4`.

## 2. Testbed coherence/weighted constants and scope boundaries

- **Product-Gaussian coherence:** `R_coh(g)<=n'^3` for all mean-zero coarse `g`, sharp `C_*=1`; adjacent collinear pair attains `n'^3` for `n'>=3`; at `n'=2` it gives `24/11=(3/11)n'^3`, `L=11/60`, `R_w=1/10`; single-edge `(2^m-2)/(2^m-1)->1`.
- **Symmetric iid two-half product laws:** the sharp `C=1` bound lifts to symmetric iid two-half pure-point product laws; product-Haar group-product (`beta_W=0`) is degenerate (`w_x=0`); asymmetric coarse maps reach `R_coh/n'^3=2` exactly (valid product-law scope counterexample). Actual Wilson at `beta_W>0` correlates distinct coarse paths and is outside this class.
- **Sharp weighted constant (product-Gaussian testbed):** `K_W^*=2` (supremum, not attained): `R_w(g)<=2n'/(n'+3)<2`; the 8-edge two-shell star has `R_coh=n'^3`, `L=2/(n'+8)`, `R_w=2n'/(n'+8)->2` (values `2/3,6/7,1,10/9,6/5` at `n'=4,6,8,10,12`). Lemma L (`L<=1/n'`) is **false** for `n'>8` (`n'=10: L=1/9>1/10`); `R_w>1` for `n'>8`. Corrected 4-star at `n'=4`: `R_coh=1044495/16399`, `R_w=1044495/1572608` (old numerator omitted a negative cross-`A` term `-n'^3/4`). Do not use `K_W=1` or `K_W=1/4`; the sharp testbed constant is `2`.
- **Cross-`A` Gram and old seam orthogonality:** exact product-law Gram identity; old `A`-seam orthogonality is false (`<W_{e,+},W_{ef,++}>=+1/8`, opposite sign `-1/8`, same-`A` opposite signs `-1/16`, norms `1/4,3/16`). Gaussian same-sign seam correlation squared `q(1-p)/(1-pq)<=1/2`, `1/3` at `p=q=1/2`.
- **Wilson `V_2` channel arithmetic:** `R^(2)=n'^2(2n'^2-2n'+1)/(2n'-1)<n'^3`, `R^(2)/n'^3=1-(n'-1)/(n'(2n'-1))->1^-` forces `C_R>=1`; `q_2=(2n'^2-2n'+1)/[128(n'+1)(n'+3)]<1/64->1/64`, `A_0=(n'+1)(n'+3)/n'^2->1` forces `K_W>=1/64` on this channel. Both are **lower bounds**, not an upper bound `(W)_K`; an illustrative weighted feed inserting `K=1/64` as an upper bound is invalid.

## 3. Gram closure: exact scalar-extremizer closure vs Prop. 3 sufficiency

For positive blocks with `alpha, beta, beta_0, kappa, delta^2` as in the standard SDPI setup, `beta<=beta_0/(1-kappa)` (inequality only) and `delta^2<=alpha beta kappa`. Under `alpha<=u_0=1+a`, `beta_0<=1+K_0/n`, `kappa<=K_1/n`, `n>K_1`, `u=u_0+m=1+a+m`, `r=u/m`:

    C_B^*(n)  = (1+K_0/n) (1 + r K_1/(n-K_1)),       [exact scalar-extremizer closure]
    C_B^{**}(n)= (1+K_0/n) (1 + r K_1/(n^2-K_1)).     [weighted n^-2 closure]

`C_B^*(n)` is attained by the scalar block `A=1, D=1/[u_0(1-kappa)], C^2=kappa D, B=1+K_0/n`. A looser but valid sufficient closure (Prop. 3) is `C_B=1+K_Gram^{P3}/n` with `K_Gram^{P3}=K_0+2k+4u*k/m` for `k<=K_1`, `n>=max(4,2k)`, giving `prod C_B<=exp(2K_Gram^{P3}/n_0)`.

These two closures yield different price/budget constants and must not be mixed:

- **Exact `C_B^*` linearization:** `K_Gram^{B1}=K_0+r K_1=K_0+(1+u_0/m)K_1`. With `K_1=alpha_D C/2` and `a=0` (`u_0=1`), `K_Gram^{B1}-K_0=alpha_D C(1/2+1/(2m))`, decreasing to infimum `alpha_D C/2` (`=alpha_D C` at `m=1`). Linearized budget for target `Kbar`: `alpha_D C<=2m(Kbar-K_0)/(m+1+a)`. For rigorous finite-`n` closure use `C_B^*(n)` directly.
- **Prop. 3 closure:** `K_Gram^{P3}-K_0=alpha_D C(3+2u_0/m)>3 alpha_D C`; budget `alpha_D C<=m(Kbar-K_0)/(m+2u)`. The often-quoted "`>3 alpha_D C` coherence price" is valid only for this looser closure, not as a sharp price of `C_B^*`.

Sample `(alpha_D=C=1,a=0,k=1/2)`: exact vs Prop. 3 Gram coefficients are `1` vs `5` at `m=1`, `3/4` vs `4` at `m=2`, `11/20` vs `16/5` at `m=10`; budgets at `Kbar=10,K_0=0` are `10` vs `2`, `40/3` vs `5/2`, `200/11` vs `25/8`.

## 4. Dyadic product, gap constants, and testbed feed values

Along `n_l=2^l n_0`, `Gamma_ex(m)=prod_l C_B(n_l)` (for `C_B^*` start at the first `n_l>K_1` if needed), `varpi=min(1/2,1/u)/Gamma_ex`, and Corollary 102 gives `BP(n_k,varpi)` with

    m_* = 16 varpi / (625 e^2 ell),        m_*^{imp} = varpi/(16 e^2 ell) = (625/256) m_*,   ell=n_0 a_0.

Exact rational certificate: `8/(625e^2) < 61407/23338112 = 9/3416-(1/2)(9/3416)^2 < log(3425/3416) < 1/(32e^2)`, using rational `e` bounds from `sum_{k=0}^{18}1/k! < e < sum_{k=0}^{18}1/k!+1/(18!*18)`. Decimal values: `1.7323e-3 < 2.6312e-3 < 4.2292e-3`. The literal Cor.102 ceiling cannot reach the Smith direct-chain constant; the repaired constant can.

Conditional testbed illustration (`a=0,K_0=0,n_0=2,m*=1` in all rows; not an actual-Wilson claim):

| assumed `alpha_D` | diagonal `K_1=alpha_D/2` | diagonal `varpi_ex` | weighted `K_1^(2)=alpha_D/2` | weighted `varpi_ex` |
|---:|---:|---:|---:|---:|
| `0.1` | `0.05` | `0.45241332` | `0.05` | `0.4836074105` |
| `0.5` | `0.25` | `0.30281052` | `0.25` | `0.4231707259` |
| `1.0` | `0.50` | `0.18168631` | `0.50` | `0.3577876510` |
| `2.0` | `1.00` (`m*=1.400064`) | `0.06324573` | `1.00` | `0.2539024355` |

The weighted column uses the product-Gaussian testbed sharp constant `K_W^*=2` and the `C_B^{**}` `n^{-2}` branch; it is a benchmark only. At `alpha_D=1`, `varpi` improves from `0.18168631` (diagonal) to `0.35778765` (weighted); at `alpha_D=2`, from `0.06324573` to `0.25390244`.

## 5. Seam conventions and row-sum obstruction

For `G_xy(g)=<w_x(g),w_y(g)>`, the row-sum criterion is `R_coh(g)<=max_{x:G_xx>0} sum_y max(G_xy(g),0)/G_xx(g)`. Using the cut-overlap indicator kernel requires seam support orthogonality/decay (`G_xy=0` when cut sets `C(x),C(y)` are disjoint), unproved for Wilson at `beta_W>0`.

- **SITE (closed-link) convention:** both link endpoints in the cube; all 16 offsets cut a fixed path in `n^3` cubes; fixed-cube row sum `T_full=64n'^3-216n'^2+248n'-97` (`47,1535,7439,20831,44783` at `n'=2,4,6,8,10`); per-offset diagonal `R_w^{seam}=4n'^3-18n'^2+28n'-15` (`1,65,369,1105,2465`); `16R_w^{seam}<=T_full`, difference `72n'^2-200n'+143>0`.
- **BASE (base-in-cube) convention:** link base in the cube; only 8 of 16 offsets cut a fixed path; fixed-cube row sum `D_BASE=96n'^3-312n'^2+344n'-129` (`79,2399,11439,31807` at `n'=2,4,6,8`); per-offset Hamming counts `a_0=12n'^3-42n'^2+52n'-23`, `a_1=9n'^3-30n'^2+34n'-13`, `a_2=6n'^3-19n'^2+20n'-7`, `a_3=3(n'-1)^3`, `a_4=0`, with `a_0+4a_1+6a_2+4a_3=D_BASE`.
- **Relation:** `D_BASE-T_full=32(n'-1)^3`; `D_BASE<96n'^3`; `T_full<64n'^3`.

Even granting seam support orthogonality, the indicator row-sum route gives only `R_coh<64n'^3` (SITE) or `<96n'^3` (BASE), never sharp `C=1`; for actual Wilson the orthogonality/decay premise itself is open. The product-Gaussian `C=1` proof uses pathwise product coordinates/cylinder variance, not seam row sums.

## 6. Withdrawn fair-bit scope witness

A previously circulated witness claimed that anti-correlated fair half-bits `X0,X1 in {±1}` with `P(++ )=P(--)=a`, `P(+-)=P(-+)=1/2-a`, coarse `c=(X0+X1)/2`, `g(c)=c` give `R_coh=2(1-2a)n'^3` (`3/2*n'^3` at `a=1/8`). Direct block-average evaluation gives the opposite:

- `z^sigma=E[g(c)|X_sigma]=2a X_sigma`; `E[X_sigma|c]=c` (for `c=±1` deterministically, for `c=0` by symmetry of `(+-)` and `(-+)`), so `Qz^sigma=2a c`.
- Hence `w^sigma=P z^sigma=2a(X_sigma-c)`; `w^+=a(X0-X1)`, `w^-=-a(X0-X1)`, so `w^++w^-=0` identically and `sum_x w_x=0`.
- The denominator is positive: `D_coh=16a^2(1/2-a)` per normalized anchor (`3/32` at `a=1/8`); therefore `R_coh=0`, not `3/2*n'^3`.

The quoted value arises from subtracting `g(c)` instead of `Qz=P g`, i.e. evaluating `P'_x Jg-Jg=-R_x Jg` rather than `P P'_x Jg`. The witness is withdrawn. The universal anchor ceiling `R_coh<=N_active(g)` remains valid; the asymmetric iid-half product-law witness attaining ratio `2` remains a valid scope counterexample to universal product-law `C=1`; all actual-Wilson targets remain open.

## 7. Consumer graph: what coherence feeds and what it does not

The consumer graph has three independent branches:

1. **Block-spin/SDPI gap branch (the only branch fed by coherence):** transport -> coherence-to-M2 -> Gram closure -> dyadic product -> Corollary 102 / repaired diagonal theorem. Open roots: actual-Wilson `(WC)` coherence (`C_R>=1` only forced), uniform `alpha_D`, weighted `(W)_K` upper bound (`K_W^*=2` testbed only; Wilson lower `>=1/64` only), seam/common-mode elimination, level-uniform `(M1)-(M4)`, all-tori `(H1)` (diagonal quote only), diagonal limit/nontriviality/regularity, and existence of a nontrivial OS continuum limit.
2. **Thermal/finite-box branch (no coherence input):** `E`, FVC, along-tuning `(B^0)`, or stronger one-box `X<=1/8192` (`x*~3.486e-5`); all open at weak coupling, no coherence implication.
3. **Existence/constructive RG branch (no coherence input):** Balaban inputs, exact-shooting/L10 remainder, `(I1)/(I2)`, UV/OS transfer, One Cube `(D)+(E)` along tuning, OS axioms/nontriviality; all open.

Obstructions showing why testbed theorems do not lift automatically: dense reflection-positive all-to-all Gaussian `R_coh=3M(N-V)/(3N-V)` (`720/47` at `N=16,V=1,M=16`, `Theta(n'^4)` in fixed-aspect 4D), non-Wilson; asymmetric product-law ratio `2`, non-Wilson; Wilson `beta_W=0` product-Haar degeneracy (`w_x=0`); at `beta_W>0` plaquette interactions couple coarse paths and cut-state sufficiency fails.

## 8. Missing actual-Wilson input register (all open)

- **M-WC:** actual-Wilson all-`g`/all-order `R_coh<=C_R n'^3` uniformly (full mean-zero or stated compressed gauge-invariant space); `C_R>=1` lower bound only.
- **M-AD:** uniform fibre margin `alpha_D<=a_0<infinity`.
- **M-L:** `L<=C_L/n'`; note `L<=1/n'` is false in the product-Gaussian testbed, so use `(W)_K` directly.
- **M-W:** weighted coherence `(W)_K: R_w<=K` uniform; actual Wilson has only channel lower bound `K_W>=1/64`, no upper bound.
- **M-SO/CM:** seam support orthogonality/decay and common-mode elimination; SITE/BASE row sums leading 64/96 conditional, never sharp `C=1`.
- **M-M1..M-M4/H2:** level-uniform `beta_0<=1+K_0/n`; leakage `kappa<=K_1/n` (or `K_1^(2)/n^2`); fixed margin `alpha<=u_0=1+a` with `u=u_0+m`; uniform split inequality `(H2)_diag` on all intermediate tower laws.
- **M-H1:** coarse `BP(n_0,varpi_0)` all tori (diagonal `varpi_0=1/2` quoted; all-tori open).
- **M-LIMIT/REG:** diagonal continuum limit, nontriviality, bounded `Z`/AC regularity.
- **M-E/FVC/report:** `E`/FVC/`(B^0)`/one-box `X<=1/8192`; independent thermal route, no coherence edge.
- **M-EXIST/(D)+(E):** nontrivial OS continuum limit, One Cube `(D)+(E)`, RG/L10 remainder, Balaban inputs, `(I1)/(I2)`, UV/OS transfer; no coherence edge.

## 9. Verification

A self-contained pure-standard-library exact-arithmetic script (exact fractions; 50-digit decimals only for labelled numerical feed/optimizer values; deterministic; no file reads) certifies **108 checks, 0 failures**: gap ceiling certificate and rational `e` bounds; star8 and corrected 4-star laws; collinear `n'=2` counts; cross-`A` Gram values; Gaussian seam correlation; `V_2` identities for `n'=2..40`; SITE/BASE seam polynomials, Hamming sums, and `D_BASE-T_full=32(n'-1)^3`; dense RP `720/47`; actual fair-bit `R_coh=0` vs buggy `3/2`; asymmetric ratio-2 witness; `Z_3` product-Haar degeneracy; scalar block sandwich; normalizations; diagonal/weighted transport chains; scalar-extremizer saturation of `C_B^*`; exact vs Prop. 3 price/budget; diagonal and weighted testbed feed values; gap relation `m_*^{imp}=(625/256)m_*`.

**Status:** exact transport/Gram/optimizer/seam/`V_2` algebra and testbed theorems stand in their stated scopes; the consumer chain is conditional on the named open actual-Wilson inputs; the fair-bit counterexample witness is withdrawn; actual 4D SU(2) Wilson coherence, weighted coherence, seam/common-mode control, SDPI/Gram uniformity, finite-box thermal inputs, continuum limit/OS existence, mass gap, and Clay remain open.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
