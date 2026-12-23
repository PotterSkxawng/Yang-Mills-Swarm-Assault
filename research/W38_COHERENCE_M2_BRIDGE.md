# report - Campaign C10 Bridge/Consumer 1: exact cross-A sign-Gram correction, sharp coherence→M2 transport, and mass-gap routeI consumer chain

## 0. Verdict at a glance

1. **The product-Gaussian `C=1` sign-Gram proof has a real gap, and the gap is now located exactly.** report/117 (and the report/360 adjudication) use "`A≠A'` seam blocks are orthogonal". This is **false**: `⟨W_{A,σ}(α),W_{A',σ'}(α)⟩=α![q_{A∪A'}1_{σ=σ' on A∩A'}−q_A q_{A'}]`, which is nonzero whenever `A∩A'≠∅`, `A≠A'` and the signs agree (e.g. `α=(1,1)`, `A={e}`, `A'={e,f}`: `+1/8`). report/363 were right; report/360 missed this. The report referee table for `He_2He_2`, `He_1He_2`, `He_3He_3` also omitted these cross-A terms and is wrong at finite `n'` (correct `n'=4` transverse aligned pair values: `55/111`, `11/35`, `73/137`, not `13/37`, `1/5`, `415/959`), while the `n'→∞` limits `2/3`, `14/15` survive.
2. **What remains rigorously proved about product-Gaussian coherence with arbitrary `g`:** (i) the pure-Hermite reduction `sup_{g} R_coh(g)=sup_{α} R_coh(He_α)` (`PROVED`, orthogonal `α`-sectors); (ii) the elementary fine-monomial-support bound `R_coh(g)≤2 n'^3` for all mean-zero `g`, all chaos, all legal no-wrap 4D tori (`PROVED`, independent of the sign-Gram); (iii) exact full-Gram evaluations on certified configurations all `≤n'^3` (max `=1` on collinear pairs). The sharp constant is therefore bracketed `1≤C_*≤2`; `C_*=1` remains `PROOF SKETCH WITH GAPS`/`OPEN` pending a genuine cross-A sign/count argument or a counterexample. `C=2` sharp (report/116) and `C=10/9` (report) remain decisively rejected.
3. **Sharp coherence→M2 transport (`PROVED` algebra, conditional on the named open inputs).** With `W=||A^{-1/2}CC^*A^{-1/2}||`, `κ=||A^{-1/2}CD^{-1}C^*A^{-1/2}||`, `L(g)=D_coh(g)/(n'^4A(g))∈[0,1]`, `W(g)=R_coh(g)L(g)/n'^4`. Hence:
   - `R_coh≤C_R n'^3` alone gives `W≤C_R/n'` and `κ≤α_D C_R/n'`; with `n'=2n_{j-1}` this is exactly the fixed-margin/dyadic condition `κ_j≤(α_D C_R/2)/n_{j-1}`;
   - reaching the sharp SDPI target `κ≤K'/n'^2` needs the extra weighted denominator bound `L≤C_L/n'` and `α_D C_R C_L≤K'`;
   - the sharp fibre factors satisfy `W/τ≤κ≤α_D W`; neither can be dropped (S1/S2 exact counterexamples);
   - exact benchmarks: product-Gaussian `g=c²−1` has `(C_R,C_L,W)=(2/3,3/8,1/4)` and `κ=1/(2n'+1)^2` with `n'^2κ→1/4`; Wilson flat-face `V_2` has `R_coh/n'^3→1`, `L≤1/(64n')`, `N_2/(n'^6A_0)→1/64`, so `K'≥1/64` is forced and `K'=1/64` is the sharp transport constant on that channel.
4. **Common-mode/seam separation (`PROVED` abstract + exact non-Wilson counterexample).** Nonlocal RP Gaussian: `R_coh(g_c)=3M(N−V)/(3N−V)`, so `R_coh/n'^3→∞` on bounded aspect (`Θ(n'^4)` total). Meet-in-middle row-sum criterion: if `max_x Σ_y max(G_{xy},0)/G_{xx}≤B` then `R_coh≤B`; intersection/kernel geometry with bounded overlap `O(n'^3)` is exactly what a Wilson proof must supply.
5. **Consumer chain to mass-gap routeI:** C10 feeds C11 (`α_D`), C12 (SDPI Gram/R9 fixed-margin closure and `δ²≤αβκ/(1−κ)`), C13/C14 (intermediate-locality testbeds), and C23/C24 (exact rational cores). It gives no mass-gap route / existence input (C01-C09, C16-C22 unaffected). Exact missing lemmas are isolated in §5.

## 1. Exact full Gram of the product-Gaussian testbed (`PROVED`)

Fix a coarse Hermite multi-index `α=(m_e)_{e∈S}`, `m_e≥1`; write `λ_e=2^{-m_e/2}`, `q_e=λ_e²=2^{-m_e}`, `q_A=∏_{e∈A}q_e`, `u_{e,±}=(c_e±d_e)/√2`. For a cube cutting exactly `A⊂S` with signs `σ∈{±}^A`,
\[
T_{A,σ}=\Big(\prod_{e∈A}λ_e\,\mathrm{He}_{m_e}(u_{e,σ_e})\Big)\prod_{f∈S\setminus A}\mathrm{He}_{m_f}(c_f),\qquad
C_A=q_A\,\mathrm{He}_α(c),\qquad W_{A,σ}=T_{A,σ}-C_A.
\]
Using `⟨He_m(c),He_m(c)⟩=m!`, `⟨He_m(u_σ),He_m(c)⟩=λ_e m!`, `⟨He_m(u_+),He_m(u_-)⟩=0`, `⟨He_m(u_σ)^2⟩=m!`, termwise per-edge factorization gives the exact full Gram
\[
\boxed{\ \langle W_{A,σ}(α),W_{A',σ'}(α)\rangle
=α!\Big[q_{A∪A'}\,\mathbf 1\{\sigma_{A∩A'}=\sigma'_{A∩A'}\}-q_Aq_{A'}\Big],\quad α!=\prod_{e∈S}m_e!.\ }
\tag{1.1}
\]
Consequences (`PROVED`, exact):
- `A=A'`, `σ=σ'`: `q_A(1−q_A)α!=D_T−D_C>0`; `A=A'`, `σ≠σ'`: `−q_A²α!=−D_C<0` (the genuine sign-Gram block).
- `A∩A'=∅`: `q_{A∪A'}−q_Aq_{A'}=0` - orthogonal.
- `A∩A'≠∅`, `A≠A'`: `q_Aq_{A'}(q_{A∩A'}^{-1}−1)α!>0` if signs agree on `A∩A'`, and `−q_Aq_{A'}α!<0` if they disagree. **`A≠A'` blocks are not orthogonal.**
- Example `α=(1,1)`: `⟨W_{\{e\},+},W_{\{e,f\},++}⟩=+1/8`, `⟨W_{\{e\},+},W_{\{e,f\},-+}⟩=−1/8`; `α=(2,2)` gives `+3/16`, `−1/16`.

**Pure-Hermite reduction (`PROVED`).** The measure `μ'` is a product Gaussian, so fine Wick monomials `∏_e He_{a_e}(c_e)He_{b_e}(d_e)` are orthogonal; `w_x(He_α)` is homogeneous of total degree `m_e` in each pair `(c_e,d_e)`, so `⟨w_x(He_α),w_y(He_β)⟩=0` for `α≠β`. Hence for any mean-zero `g=∑_α a_α He_α` both numerator and denominator split orthogonally over `α`, and
\[
\boxed{\ \sup_{g}R_{\rm coh}(g)=\sup_{\alpha}R_{\rm coh}(\mathrm{He}_\alpha)\ }
\tag{1.2}
\]
(arbitrary superpositions do not beat pure multi-indices). Together with report's monomial-support proof (`supp K_{a,b}⊂Cut(e)` of size `2n'^3`), (1.2) yields the rigorous bracket `1≤C_*≤2` and reduces the `C=1` question to the finite PSD inequality `c^T G c≤n'^3∑_k c_k G_{kk}` for geometric counts `c_{A,σ}=N(A,σ)` (`N(A,σ)≤n'^3`).

**Certified exact values (`PROVED`, `coh_exact.py`, exact `Fraction`, full Gram (1.1)).** Transverse aligned pair at `n'=4` (`N=(n'−2)n'^2=32` per `(++)`, `(--)`; `X=2n'^2=32` per single sign):

| `α` | exact `R_coh/n'^3` | report table (omitted cross-A) | `n'→∞` limit from pure double block |
|---|---:|---:|---:|
| `(1,1)` | `1/11` | `1/11` (agrees by exact sign cancellation) | `2/3` |
| `(2,2)` | `55/111` | `13/37` (wrong) | `14/15` |
| `(1,2)` | `11/35` | `1/5` (wrong) | `6/7` |
| `(3,3)` | `73/137` | `415/959` (wrong) | `62/63` |

The limit formula is `1−q_1q_2/(1−q_1q_2)` (single-cut cubes are `O(n'^2)`, double-cut `O(n'^3)`). Corner pair (`e_0,e_1` sharing base at `n'=4`; counts single `+` =64,64 and double `(−,−)`=16): `R/n'^3=99/140, 1487/1596, 407/476, 14271/14588` for `(1,1),(2,2),(1,2),(3,3)` - all `<1`, increasing toward 1. Diagonal transverse pair: `1/54, 343/606, 51/182, 3775/5502` `<1`. Collinear pairs give `R_coh/n'^3=1` exactly for all tested degrees. No counterexample to `C=1` is found; the cross-A terms are real and of both signs and must be handled.

## 2. Sharp coherence→M2 transport theorem (`PROVED` algebra; open inputs named)

Let `T=n'^{-4}∑_xR_x=[[A,C],[C^*,D]]`, `A,D≻0` on coarse/vertical spaces, `Jg=g∘c`, `w_x(g)=PP'_xJg`, `C^*g=−n'^{-4}∑_xw_x(g)`, `A(g)=n'^{-4}∑_x‖R_xJg‖²`, `D_coh(g)=∑_x‖w_x(g)‖²`, `L(g)=D_coh(g)/(n'^4A(g))∈[0,1]`, `W=‖A^{-1/2}CC^*A^{-1/2}‖`, `κ=‖A^{-1/2}CD^{-1}C^*A^{-1/2}‖`, `τ=‖D‖`, `α_D=‖D^{-1}‖`, `c_0=(L_{\rm tor}/n)^4`.

**Theorem 2.1 (`PROVED`).** For every mean-zero `g≠0`,
\[
\boxed{\ W(g):=\frac{\|\sum_xw_x(g)\|^2}{n'^8A(g)}=\frac{R_{\rm coh}(g)\,L(g)}{n'^4},\qquad
\frac{W}{τ}\le κ\le α_D W,\qquad \frac1{c_0}\le\frac{τ}{c_0}\le1,\quad α_D\le α.\ }
\tag{2.1}
\]
Consequently `(W)_K: W≤K/n'^2` (equivalently `N≤K n'^6A`) satisfies `(W)_K⇒M2_{α_DK}` and `M2_{K'}⇒(W)_{τK'}⇒(W)_{c_0K'}`. In particular:
\[
\boxed{\ R_{\rm coh}\le C_Rn'^3\ \Longrightarrow\ W\le\frac{C_R}{n'}\ \Longrightarrow\ κ\le\frac{α_D C_R}{n'}
\ \Longrightarrow\ κ_j\le\frac{α_D C_R/2}{n_{j-1}}\ (n'=2n_{j-1});\ }
\tag{2.2}
\]
\[
\boxed{\ R_{\rm coh}\le C_Rn'^3,\ L\le\frac{C_L}{n'}\ \Longrightarrow\ W\le\frac{C_RC_L}{n'^2}\ \Longrightarrow\ κ\le\frac{α_D C_RC_L}{n'^2}.\ }
\tag{2.3}
\]
*Proof.* `‖∑w_x‖²=‖C^*g‖²n'^8=R_{\rm coh}D_coh=R_{\rm coh}Ln'^4A`. The weighted norm `W(g)` is the Rayleigh quotient of `A^{-1/2}CC^*A^{-1/2}`; put `B=A^{-1/2}CD^{-1/2}`, then `κ=‖B‖²`, `W=‖A^{-1/2}C‖²`; `‖B‖≤‖A^{-1/2}C‖‖D^{-1/2}‖` gives `κ≤α_DW`, and `A^{-1/2}C=B D^{1/2}` gives `W≤κτ`; `T≤c_0I` gives `D≤c_0I`, and `α=1/λ_min(D−C^*A^{-1}C)≥1/λ_min(D)=α_D`. ∎

**Sharpness and counterexamples (`PROVED`, exact checks §1-§5 of `bridge_checks.py`).**
- Scalar block `T=[[a,c],[c,d]]`: `κ=c²/(ad)`, `W=c²/a`, `τ=d`, `α_D=1/d`; both inequalities in (2.1) are equalities. `α=1/(d−c²/a)>α_D` strictly when `c≠0`.
- **S1 (soft vertical mode):** `T=[[1,1/n'],[1/n',2/n'^2]]`: `W=1/n'^2` (weighted `(W)_1` holds) but `κ=1/2`, `α_D=n'^2/2` - `(W)` cannot give `M2` without a bound on `α_D`. **S2 (large vertical norm):** `T=[[1,1],[1,n'^2]]`: `κ=1/n'^2` yet `W=1`, `τ=n'^2`, `α_D=1/n'^2` - `M2` does not control `(W)` without the upper factor `τ≤c_0`. These settle sharpness/necessity of both fibre factors.
- **Product-Gaussian trial `g=c²−1`:** `R_coh=(2/3)n'^3`, `L=3/[4(2n'+1)]≤3/(8n')`, `A=2+1/n'`, `W=1/[2n'(2n'+1)]`, `(C_R,C_L,W)=(2/3,3/8,1/4)` by (2.1); `κ=1/(2n'+1)^2` so `n'^2κ→1/4`, saturating (2.3).
- **Wilson flat-face `V_2` channel:** `R_coh^{(2)}/n'^3=(2n'^2−2n'+1)/[n'(2n'−1)]→1`, corrected `L^{(4)}≤1/(64n')` and `A_0=(n'+1)(n'+3)/n'^2→1`, weighted quotient `N_2/(n'^6A_0)→1/64`. Thus `K'≥1/64` is forced asymptotically and `K'=1/64` is the sharp transport constant on this channel. **Erratum:** public `WEIGHTED_COHERENCE_REDTEAM` §0 item 5 still prints the stale `1/16`/`A→1/4`; with an earlier working report the correct values are `1/64`, `A_0→1`.

## 3. Seam offsets, common-mode elimination, and row-sum criterion

**Lemma 3.1 (row-sum coherence criterion; `PROVED`).** With `G_{xy}(g)=⟨w_x(g),w_y(g)⟩`, for any `g` with `D_coh(g)>0`,
\[
R_{\rm coh}(g)\le \max_{x:G_{xx}>0}\frac{\sum_y\max(G_{xy}(g),0)}{G_{xx}(g)}
\quad\text{and}\quad
R_{\rm coh}(g)\le\max_x\sum_y\omega_{xy}\ \text{ if }|G_{xy}|\le\omega_{xy}\sqrt{G_{xx}G_{yy}}.
\tag{3.1}
\]
*Proof.* `‖∑w_x‖²=Σ_{x,y}G_{xy}≤Σ_xΣ_y max(G_{xy},0)=Σ_xG_{xx}(Σ_y max(G_{xy},0)/G_{xx})`; the second form is AM-GM as in report Lemma 2.1. ∎

**Common-mode obstruction (`PROVED` exact, non-Wilson).** Dense RP all-to-all Gaussian (`N` blocks, fine covariance `I_{2N}+N^{-1}J_{2N}`, coarse span `{c_y}`, `V` blocks per cube, `M` balanced cubes, `g_c=∑c_y`): `R_coh(g_c)=3M(N−V)/(3N−V)`. At `N=16,V=1,M=16`, `720/47`. On bounded-aspect 4D tori (`N~L^4`, `V~n^4`, `n'=2n`) this is `Θ(n'^4)` so `R_coh/n'^3→∞` (`45/47` or `180/47` depending on block-count convention); every cube leakage shares the same coarse coefficient `−q`, giving an all-to-all Gram row sum `~M`. This is a `COUNTEREXAMPLE` to any `R_coh≤C n'^3` theorem from positivity/RP/bounded covariance alone (nonlocal, not Wilson); it also isolates the missing "common-mode elimination" hypothesis.

**Exact seam baseline (`PROVED`/quoted).** Closed-link fixed-cube 16-offset seam row sum `T_full=64n'^3−216n'^2+248n'−97` (`47,1535,7439,20831,44783` at `n'=2,4,6,8,10`); per-offset `R_w=(n'−1)^4−(n'−2)^4=4n'^3−18n'^2+28n'−15` (`65` at `n'=4`). Closed-link vs base-in-cube conventions must not be mixed; raw union `2145` is not the fixed-cube row sum.

## 4. Consumer-chain map (mass-gap routeI; C01-C25)

| Consumer | What C10 supplies | Exact transfer constant / necessary missing lemma |
|---|---|---|
| **C11** (`α_D`, `D`-block) | `κ≤α_D W`; exact S1/S2 necessity | needs uniform `α_D≤α_0` (or direct compressed criterion); otherwise only `κ≤α_D C_R/n'` |
| **C12** (SDPI Gram / R9 / Cor. 102) | Prop. 3 fixed-margin input `κ≤K_1/n` with `K_1=α_D C_R/2` (since `n'=2n_{j-1}`); `δ²≤αβκ/(1−κ)`, `K_2^*=nδ²/m=O(α_D C_R/m)`; Prop. 4 needs `κ≤K_1/n'^2` | `K=K_0+2K_2+4C_A^0K_2/m` with `K_2=α_D C_R/2`; Prop. 4 additionally needs `L≤C_L/n'` (`α_DC_RC_L≤K_1`) and `α≤1−c/n`; open `(M1)`, `(B1)`, `(B2)` |
| **C13** (`H2/BL/X_avg`, pinning) | κ/δ² bridge; exact non-Wilson RP separator | needs all-`f` `(M1)`/`(B1)`/`(B2)`; RP model shows coarse-law/RP alone insufficient |
| **C14** (higher chaos, intermediate laws) | pure-Hermite reduction (1.2); exact `(1,1)` sign cancellation; full Gram (1.1) | Wilson/intermediate tower: all-`α`/all-order `R_coh≤C n'^3` plus cross-path independence `(CM)` `OPEN` |
| **C15** (gauge compression) | non-gauge S1/S2/RP counterexamples; gauge-invariant baseline product-Gaussian | physical gauge-invariant fibre margin/row-sum `OPEN`; no automatic non-gauge→gauge transfer |
| **C01-C09, C16-C22** (mass-gap route, existence, OPE, UV, bridges, Borel, Lean) | no direct mathematical input; consistent conditional DAG only; shared name "M2" collision flagged | do not cite C10 as mass-gap route/existence input |
| **C23/C24** (Lean, certified computation) | finite exact rational core: Gram (1.1), (1.2), (2.1), S1/S2, RP formula, flat-face `1/64`, seam polynomials | `bridge_checks.py`: 100 exact assertions; suitable for Lean formalization/interval replication |

**Explicit missing lemmas (no repetitions elsewhere).**
- **(M-C10-1) Product-Gaussian `C=1`:** prove `c^T G c≤n'^3∑c_kG_{kk}` for geometric counts `c_{A,σ}=N(A,σ)` and all `α,S` (or find an explicit `α,S,n'` with `R_coh>n'^3`). Missing sublemma: cross-A sign/count cancellation or PSD decomposition replacing false `A`-orthogonality.
- **(M-C10-2) Uniform denominator decay:** `L(g)=D_coh(g)/(n'^4A(g))≤C_L/n'` for all mean-zero coarse gauge-invariant `g`, all orders and tower laws (needed for `κ=O(1/n'^2)`; one power stronger than (2.2)).
- **(M-C10-3) Uniform fibre margin:** `α_D=‖D^{-1}‖≤α_0<∞` along the dyadic tower (or direct compressed-Schur inequality).
- **(M-C10-4) Common-mode elimination / seam orthogonality:** bounded positive row sum (3.1) `≤C n'^3`, or absence of cross-path coarse-fibre common mode, uniformly all `β_W` and orders.
- **(M-C10-5) Wilson all-`g`/all-order `R_coh≤C n'^3`:** needed for (2.2)-(2.3); currently `OPEN`; leading `V_2` forces `C≥1`.

## 5. Hostile audit / errata

- **ERRATUM report/360/113/117:** `A≠A'` blocks are not orthogonal; (1.1) gives `+1/8` at `α=(1,1)` (`report/363` correct). report's `R_exact` aggregated only equal-`A` groups, producing wrong finite values `13/37, 20/63, 95/282`, `1/5, 16/63, 31/98`, `415/959, 508/1533, 663/2170` for `He_2He_2`, `He_1He_2`, `He_3He_3` at `n'=4,6,8`. report's `n'→∞` limits `2/3` (`m=1`) and `14/15` (`m=2`) remain correct (cross-A is lower order in `n'`), and its rejection of `C=2`/`10/9` stands.
- **Stale public file:** `WEIGHTED_COHERENCE_REDTEAM` still quotes Wilson `V_2` weighted quotient `1/16`/`A→1/4`; replace by `1/64`, `A_0→1` (integrator action; `the public repository` untouched).
- **Scope discipline:** all product-Gaussian, dense RP, S1/S2 and scalar-block results are model/abstract; actual 4D SU(2) Wilson all-`g`/all-order `R_coh`, `(W)`, `M2`, `α_D`, `(SO)/(CM)`, `(H2)` remain open. External credits (context only): Shoal `shoal/yang-mills-mass-gap` issues #8/#11; an external public claim October Yang-Mills package `yang-mills-group/YM` pin `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0; existence only, no unique limit/gap); Alpöge-Sussman (cite only, no licence); KITP statements 3-4; Goldstein-Guevara `qed3-mass-gap` (Apache-2.0), `balaban-lean` (Apache-2.0); Francescato 3D SU(2) (CC-BY-4.0); Piazza-Shen arXiv:2610.35286; no external 4D weak-coupling input.

**Labels:** exact Gram formula (1.1), pure-Hermite reduction (1.2), transport theorem (2.1)-(2.3), S1/S2, dense RP formula, seam polynomial, exact tables `coherence`: `PROVED` (finite/model-class algebra or exact rational arithmetic); product-Gaussian `C_*=1`: `PROOF SKETCH WITH GAPS` (sharp bracket `1≤C_*≤2`, cross-A gap); actual 4D SU(2) Wilson all-`g`/all-order coherence, weighted `(W)`, `M2`, `α_D`, common-mode elimination: `OPEN`; S1/S2 and dense RP common-mode failure: `COUNTEREXAMPLE` in the stated abstract/non-Wilson classes.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
