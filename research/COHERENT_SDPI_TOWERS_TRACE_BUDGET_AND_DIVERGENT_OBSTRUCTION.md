# Coherent conditional-expectation SDPI towers: exact trace-budget summability and obstruction to the divergent intermediate-law tower

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | `PROVED` (coherent-tower trace-budget theorem): in any finite **coherent** conditional-expectation SDPI tower `X_0 -> X_1 -> ... -> X_J` with rung-wise resampling operators `K_j` that are convex combinations of proper binary conditional-expectation projections and with the exterior-information inequality `(DEF)` (`B_{c,j} >= A_j`, equivalently `K_j <= P_j K_{j-1} P_j`), letting `mu = ||K_0|| < 1`, one has the exact trace identity `tr(Delta_j)+tr(N_j)=t_{j-1}-t_j` (`t_j=tr K_j <= 1`), hence `sum_j [(beta0_j-1)+kappa_j] <= (1/(1-mu)+1/(1-mu)^2) * (t_0-t_J) <= 1/(1-mu)+1/(1-mu)^2` uniformly in depth `J`; every such tower satisfies the earlier report summability criterion, with at most `2/(1-mu)^2` rungs having `kappa_j>=1/2` and `sum_{j:kappa_j<1/2} kappa_j/(1-kappa_j) <= 2/(1-mu)^2`. `PROVED` (coherence identity and dimension obstruction): `B_{c,j}=(c0_j/c0_{j+1}) T_{j+1}` and `dim H_c^{(j)}=|X_j|-1`, `dim H_v^{(j)}=|X_{j-1}|-|X_j|`, so no finite coherent tower of depth `>=2` has all rungs scalar `(dim H_c,dim H_v)=(1,1)`. `PROVED`/`COUNTEREXAMPLE` (explicit rational tower): a single-contrast nested chain with `s_1^2=1/4`, `s_j^2=1/j^2` (`j>=2`) and slack `delta_j=1/(j+3)^2` is coherent and satisfies `(DEF)` at every rung with exact rational invariants `beta0_j = 1 + delta_j a_{j-1} c_j^2/(1-a_{j-1}c_j^2)`, `kappa_j = a_{j-1}^2 c_j^2 s_j^2/[(1-a_{j-1}c_j^2)(1-a_{j-1}s_j^2)]`, lower bounds `kappa_j >= (243/16384)/j^2`, `beta0_j-1 >= (27/256)/(j+3)^2`; it violates every all-`f` power-law `(M1)` and `(M2)` bound (`n_j^p kappa_j -> infinity` for every `p>0`, `n_j(beta0_j-1)->infinity`) while still satisfying the summability condition. `PROVED`/obstruction: the divergent earlier report tower (`beta0_j=1`, `kappa_j=1/(l^2+1)` on a block of length `2l+1`) cannot be realized by a coherent finite `(DEF)` tower with `||K_0||<1`; at `L=16` (288 rungs) its partial leakage exceeds `2H_16-1/2 = 2256379/360360 > 25/4 = (1-3/5)^{-2}`, so `||K_0||>3/5` is forced, and arbitrarily long prefixes force `||K_0|| -> 1` (asymptotic degeneracy of the finest resampling form). `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)` on intermediate non-Wilson laws, all-tori `(H1)`, and A' diagonal limit/regularity/nontriviality. |
| Scope | Finite coherent conditional-expectation SDPI towers in the Riesz/resampling formalism of `research/SDPI_H2.md` Sec. 1 (finite probability spaces, nested coarse sigma-algebras, averages of binary cube-complement conditional expectations); exact rational algebra and certified rational inequalities. No actual 4D SU(2) Wilson measure estimate, no continuum mass-gap theorem, and no Clay-level claim is proved. Every model statement is explicitly separated from actual Wilson. |
| Constants | `mu=||K_0||<1`, `t_j=tr K_j<=1`; step identity `tr(Delta_j)+tr(N_j)=t_{j-1}-t_j`; budget `sum_j(tr Delta_j+tr N_j)=t_0-t_J<=1`; invariant bounds `beta0_j-1 <= tr(Delta_j)/(1-mu)`, `kappa_j <= tr(N_j)/(1-mu)^2`; uniform summability `sum_{j=1}^J[(beta0_j-1)+kappa_j] <= 1/(1-mu)+1/(1-mu)^2`. Explicit tower (`a_0=1/2`, `delta_j=1/(j+3)^2`): `a_J = 9(J+1)(J+4)/[64 J(J+3)] >= 9/64`; certified `J=9`: `a_9=65/384`, budget `127/384`, `sum kappa_j = 0.137167... <= 4`, `sum(beta0_j-1+kappa_j) = 0.214190... <= 6`, `sum kappa_j/(1-kappa_j) = 0.146526... <= 8`; lower bounds `kappa_j >= (243/16384)/j^2`, `beta0_j-1 >= (27/256)/(j+3)^2`. Divergent-tower arithmetic: `2H_16-1/2 = 2256379/360360 = 6.261458... > 25/4 = 6.25`, `2H_15-1/2 = 6.136458... <= 25/4`; blocks `1..16` cover `17^2-1=288` levels. |
| Files | `CLAIM.md`, `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, no file/network reads), `checks.log` (`SUMMARY PASS=188 FAIL=0 TOTAL=188`), `submission.log`. Exploratory float scripts used during construction were removed; none is part of any certificate. |
| One-line public summary | In any coherent finite conditional-expectation SDPI tower satisfying the exterior-information inequality, rung defects and leakages obey an exact trace-budget telescoping law and are therefore summable with a depth-uniform bound; a rational coherent tower realizes non-power-law `(M1)/(M2)` leakage, and the divergent abstract intermediate-law tower is proved not coherently realizable. |
| Opening exploited | report C07 next-wave target (i) and earlier report item 3 (tower-level coherence of the earlier report abstract scalar-block towers); earlier report exact summability criterion and rational counterexample towers; earlier report/128/123 optimizers and 19-node conditional DAG; earlier report/127/132 sharp closure `C_B*`, margin envelope and critical-margin theory; `research/SDPI_H2.md` Sec. 1 exact Riesz/resampling formalism; earlier report/191/195 sharp block algebra. |
| Result -> ledger status change | Opening exploited -> exact coherent-tower trace-budget theorem + explicit rational coherent tower + divergent-tower coherence obstruction -> C07-L6 moves from unstructured `OPEN` to a proved coherent-class characterization: coherence plus the v7 exterior-information inequality forces summability with an explicit depth-uniform budget `1/(1-mu)+1/(1-mu)^2`, the divergent earlier report intermediate-law tower is not coherently realizable with `||K_0||<1` (any approximating family must have `||K_0||->1`), and the power-law failures of `(M1)` and `(M2)` are coherently realized by an explicit rational tower. Actual-Wilson `(M4)`, `(M1)-(M3)`, `(H1)` and A' remain `OPEN`. |

---

## 1. Setup: SDPI rungs and coherent towers

### 1.1 One SDPI rung

Let `(X, mu)` be a finite probability space and let `c: X -> Y` be a coarse map with `nu = c_* mu`. On `L^2_0(mu)` and `L^2_0(nu)` let `C` be conditional expectation and `J` its isometric lift, `Pi = J C`. Let `K'` be an averaged fine cube-resampling operator and `K` an averaged coarse cube-resampling operator:
`K' = sum_T w'_T P'_T`, `K = sum_S w_S P^c_S`, where `P_T` is conditional expectation given the indicator of a subset (`cube`) `T` (so on `L^2_0` it is the rank-one projection onto the normalised contrast of `T` whenever `0<mu(T)<1`, and zero for `T=X`). Put `c0>0` and define the forms and Riesz operators (`SDPI_H2.md` Sec. 1)
`E(f)=c0<f,(I-K')f>_mu`, `B(g)=c0<g,(I-K)g>_nu`, `A(f)=||(I-Pi)f||^2`,
`T=c0(I-K')`, `T_A=I-Pi`, `T_B=c0 C^*(I-K)C`, `B_c = T_B|_{H_c}`.
In the splitting `L^2_0(mu)=H_c\oplus H_v` (with `H_c=J L^2_0(nu)`), write `T=[[A_T,C_T],[C_T^*,D_T]]` and define the rung invariants
`alpha=||D_A^{-1}||`, `D_A=D_T-C_T^*A_T^{-1}C_T`;
`beta0=||A_T^{-1/2}B_c A_T^{-1/2}||`;
`kappa=||A_T^{-1/2}C_T D_T^{-1}C_T^*A_T^{-1/2}||`;
`beta=||B_c^{1/2}(A_T-C_TD_T^{-1}C_T^*)^{-1}B_c^{1/2}||`;
`delta^2=||T_A T^{-1}T_B^{1/2}||^2`.

This is the exact setting of `research/SDPI_H2.md` Sec. 1 and of the sharp scalar-block chain (`delta^2<=alpha*beta*kappa`, `beta<=beta0/(1-kappa)`, scalar closure `G=beta0(1+r kappa/(1-kappa))`, `r=u/m`). All statements below are finite-dimensional Hilbert-space algebra for this object; no Wilson-specific input is used.

### 1.2 Coherent tower

A **coherent finite SDPI tower of depth `J`** is the data of finite sets `X_0, X_1, ..., X_J`, coarse maps `c_j: X_{j-1}->X_j` (`j=1..J`), laws `mu_0` on `X_0` and `mu_j=(c_j)_* mu_{j-1}`, and operators `K_0,...,K_J` on `L^2_0(X_j)` such that:

1. (`Resampling form`) for every `j`, `K_j = sum_T w_{j,T} P^{mu_j}_T` is a convex combination (`w_{j,T}>=0`, `sum_T w_{j,T}<=1`, the remaining weight on the zero-on-`L^2_0` full-set cube) of conditional-expectation projections `P_T` for proper nonempty subsets `T` of `X_j`. Equivalently `K_j` is a positive contraction on `L^2_0(mu_j)` and `t_j:=tr_{L^2_0(mu_j)} K_j = sum_{T proper} w_{j,T} <= 1`.
2. (`Coherence`) the coarse resampling operator of rung `j` is the same operator as the fine resampling operator of rung `j+1`: rung `j` (`j=1..J`) has fine space `X_{j-1}`, fine operator `K_{j-1}`, coarse space `X_j`, coarse operator `K_j`; rung 1 uses `K_0` as fine resampling. This is exactly the multiscale consistency condition that the coarse law at level `j` is the fine law at level `j+1` with its own cube-resampling operator.
3. (`Exterior-information inequality (DEF)`) for every rung `j=1..J` and every coarse-observable `g in L^2_0(nu_j)`,
   `B(g) >= E(Jg)`, i.e. `<g,(I-K_j)g>_{mu_j} >= <Jg,(I-K_{j-1})Jg>_{mu_{j-1}}`.
   This is the v7 Prop. 109(ii) inequality `E'(Jg)<=E^c(g)` (`rationale`: coarse cube-resampling entropy dominates the fine one on coarse functions). In the block decomposition it is equivalent to `K_j <= P_j K_{j-1} P_j` on `H_c^{(j)}`, where `P_j=Pi_j` is the conditional expectation from `X_{j-1}` to `X_j` lifted to `L^2_0(mu_{j-1})`.
4. (`Positivity of the finest form`) `T_1 = c0_1(I-K_0)>0` on `L^2_0(mu_0)`, equivalently `mu := ||K_0|| < 1`.

Rung `j` invariants `alpha_j, beta0_j, kappa_j, beta_j, delta_j^2` are those of Sec. 1.1 with `K'=K_{j-1}` and `K=K_j`.

---

## 2. Main theorem: exact trace-budget telescoping and forced summability

**Theorem 1 (`PROVED`; coherent-tower trace-budget theorem).** Let `(X_0,...,X_J; c_j; mu_j; K_0,...,K_J)` be a coherent finite SDPI tower of depth `J` satisfying `(DEF)` and let `mu = ||K_0|| < 1`. Put `P_j=Pi_j`, `Q_j=I-P_j` (operators on `L^2_0(mu_{j-1})`), and identify `K_j` on `L^2_0(X_j)` with its isometric lift `J_j K_j C_j` on `H_c^{(j)} subset L^2_0(mu_{j-1})`. Define
`M_j := P_j K_{j-1} P_j`, `N_j := Q_j K_{j-1} Q_j`, `Delta_j := M_j - K_j`.
Then for every `j=1..J`:

1. `Delta_j >= 0`, `N_j >= 0`, and `||K_j|| <= ||K_{j-1}|| <= ... <= ||K_0|| = mu < 1`.
2. (`Step trace identity`) `tr_{L^2_0(mu_{j-1})}(Delta_j) + tr_{L^2_0(mu_{j-1})}(N_j) = t_{j-1} - t_j`, where `t_j = tr K_j in [0,1]`.
3. (`Total trace budget`) `sum_{j=1}^J [tr(Delta_j)+tr(N_j)] = t_0 - t_J <= t_0 <= 1`.
4. (`Rung invariant bounds`) `beta0_j - 1 = lambda_max(A_j^{-1/2} Delta_j A_j^{-1/2}) <= tr(Delta_j)/(1-mu)`, and `kappa_j <= tr(N_j)/(1-mu)^2`, where `A_j := I-M_j` is the compression of `I-K_{j-1}` to `H_c^{(j)}`.
5. (`Depth-uniform summability`)
   `sum_{j=1}^J [(beta0_j-1) + kappa_j] <= (1/(1-mu) + 1/(1-mu)^2) * (t_0 - t_J) <= 1/(1-mu) + 1/(1-mu)^2`.
   Moreover at most `2/(1-mu)^2` rungs can have `kappa_j >= 1/2` (uniformly in depth), and on all remaining rungs `kappa_j/(1-kappa_j) <= 2 kappa_j`, so `sum_{j: kappa_j<1/2} kappa_j/(1-kappa_j) <= 2/(1-mu)^2`. In particular every coherent finite `(DEF)` tower satisfies the earlier report summability condition `sum_j[(beta0_j-1)+kappa_j/(1-kappa_j)] < infinity`, with a depth-uniform bound on `sum_j[(beta0_j-1)+kappa_j]` and on the tail of the `kappa`-ratio series beyond the first `2/(1-mu)^2` rungs.

**Proof.**

*(1)* `(DEF)` is `I-K_j >= P_j(I-K_{j-1})P_j = I-P_jK_{j-1}P_j` on `H_c^{(j)}`, i.e. `Delta_j=M_j-K_j>=0`. `N_j=Q_jK_{j-1}Q_j>=0` because `K_{j-1}>=0` (a convex combination of projections). Since `K_j<=M_j<=||K_{j-1}|| P_j`, `||K_j||<=||K_{j-1}||`. Finally `T_1=c0_1(I-K_0)>0` gives `||K_0||<1`.

*(2)* In the orthogonal splitting `L^2_0(mu_{j-1})=H_c^{(j)} \oplus H_v^{(j)}` (i.e. ranges of `P_j` and `Q_j`), write `K_{j-1}` in block form
`K_{j-1} = [[ M_j, C_j ],[ C_j^*, N_j ]]`, with `C_j=P_jK_{j-1}Q_j`.
The trace of the off-diagonal blocks of a trace-class/self-adjoint operator is zero in a block decomposition (`tr K_{j-1} = tr M_j + tr N_j`); hence `t_{j-1}=tr M_j+tr N_j`. Also `tr K_j = t_j` is unchanged by the isometric lift, and `tr Delta_j = tr M_j - tr K_j = tr M_j - t_j`. Subtracting gives `tr Delta_j + tr N_j = (tr M_j - t_j)+(t_{j-1}-tr M_j)=t_{j-1}-t_j`.

*(3)* Telescope (2) over `j=1..J` and use `t_J>=0`, `t_0<=1`.

*(4)* On `H_c^{(j)} ≅ L^2_0(mu_j)`, `B_c/c0_j = I-K_j` and `A_T/c0_j = I-M_j = A_j`. Since `||M_j||<=||K_{j-1}||<=mu`, `A_j >= (1-mu)I`. Therefore
`beta0_j = ||A_j^{-1/2}(A_j+Delta_j)A_j^{-1/2}|| = || I + A_j^{-1/2}Delta_j A_j^{-1/2} || = 1 + lambda_max(A_j^{-1/2}Delta_j A_j^{-1/2})`,
using `Delta_j>=0`. Since `A_j^{-1} <= (1-mu)^{-1}I` and `lambda_max(Delta_j)<=tr Delta_j`,
`beta0_j-1 <= tr(Delta_j)/(1-mu)`.

For `kappa_j`, `c0_j` cancels: in the same splitting,
`A_T = c0_j A_j`, `C_T = -c0_j P_jK_{j-1}Q_j`, `D_T = c0_j(I-N_j)`. Thus
`kappa_j = || A_j^{-1/2} C_j (I-N_j)^{-1} C_j^* A_j^{-1/2} || <= ||A_j^{-1}|| ||(I-N_j)^{-1}|| ||C_j||^2 <= (1-mu)^{-2} ||C_j||^2`,
where `C_j=P_jK_{j-1}Q_j` (sign irrelevant) and we used `||N_j||<=||K_{j-1}||<=mu` so `||(I-N_j)^{-1}||<=(1-mu)^{-1}`. For the positive block operator `K_{j-1}>=0`, the standard PSD block inequality gives `C_j C_j^* <= ||M_j|| N_j` (equivalently `C_j^*C_j <= ||M_j|| N_j`); taking norms, `||C_j||^2 <= ||M_j|| ||N_j|| <= ||N_j|| = lambda_max(N_j) <= tr N_j` because `||M_j||<=1`. Hence `kappa_j <= tr(N_j)/(1-mu)^2`.

*(5)* Sum (4) and apply (3):
`sum_j[(beta0_j-1)+kappa_j] <= (1/(1-mu)) sum_j tr Delta_j + (1/(1-mu)^2) sum_j tr N_j <= (1/(1-mu)+1/(1-mu)^2) sum_j(tr Delta_j+tr N_j) = (1/(1-mu)+1/(1-mu)^2)(t_0-t_J)`.
For the summability form: `t_0-t_J<=1`; for every `j`, `kappa_j<1` (strict, since `A_j,D_T>0`), and the number of rungs with `kappa_j>=1/2` is at most `2 sum_j kappa_j <= 2/(1-mu)^2`, while on the remaining rungs `kappa_j/(1-kappa_j) <= 2 kappa_j`, giving `sum_{j: kappa_j<1/2} kappa_j/(1-kappa_j) <= 2/(1-mu)^2`. Hence every coherent finite tower satisfies `sum_j kappa_j/(1-kappa_j)<infinity`; for an infinite coherent tower only finitely many (uniformly bounded count) rungs can have `kappa_j>=1/2`, and the tail is uniformly bounded. ∎

**Corollary 1 (`PROVED`; cross-rung identity).** In a coherent tower, for every `j=1..J-1`, on `L^2_0(mu_j)` (identified with `H_c^{(j+1)}`),
`B_{c,j} = (c0_j/c0_{j+1}) T_{j+1}`.
Indeed both sides equal `c0_j(I-K_j)` on coarse functions because rung `j+1` has fine operator `K_j` and `T_{j+1}=c0_{j+1}(I-K_j)`. Thus the coarse form of one rung is exactly the fine form of the next rung up to the prefactor `c0`; this is the exact content of coherence.

**Corollary 2 (`PROVED`; dimension obstruction).** For a surjective coarse map `c_j: X_{j-1}->X_j`, `dim H_c^{(j)}=|X_j|-1` and `dim H_v^{(j)}=|X_{j-1}|-|X_j|`. If rung `j` is scalar, i.e. `dim H_c^{(j)}=dim H_v^{(j)}=1`, then `|X_j|=2` and `|X_{j-1}|=3`; rung `j+1` would require fine space `X_j` of size 3, impossible since `|X_j|=2`. Hence no finite coherent tower of depth `J>=2` has every rung scalar `(1,1)`. The single-rung scalar realization (`earlier report`'s 3-point construction; `earlier report`'s claimed certificate) cannot be iterated verbatim as a coherent tower: any multi-rung coherent realization must use non-scalar blocks (`dim H_c>=2` or `dim H_v>=2`).

---

## 3. An explicit rational coherent tower: power-law `(M1)/(M2)` fail while summability holds

Fix depth `J>=1` and `a_0=1/2` (so `mu=||K_0||=1/2<1`). Define rational numbers:
- `s_1^2=1/4`, `s_j^2=1/j^2` for `j>=2`; `c_j^2=1-s_j^2` (`c_1^2=3/4`, `c_j^2=1-1/j^2`).
- `r_0=1`, `r_j=r_{j-1} c_j^2`, `q_j=1/(1+r_j) in (1/2,1)` for `j=0..J` (`q_0=1/2`).
- `delta_j=1/(j+3)^2`, `a_j = a_{j-1} c_j^2 (1-delta_j)` for `j>=1`.

**State spaces.** `X_0` has the `J+2` atoms `A_0, b_1, ..., b_{J+1}` with weights `q_0, q_1-q_0, ..., q_J-q_{J-1}, 1-q_J`. For `j=1..J`, `c_j: X_{j-1}->X_j` merges the two atoms `A_{j-1}` and `b_j` into one atom `A_j` and leaves all other atoms untouched; thus `X_j` has the `J+2-j` atoms `A_j,b_{j+1},...,b_{J+1}` with weights `q_j, q_{j+1}-q_j, ..., q_J-q_{J-1}, 1-q_J`. All weights are positive and sum to 1; the maps are surjective.

**Resampling operators.** Let `e_j` be the unit mean-zero contrast of atom `A_j` in `L^2_0(mu_j)` and put
`K_j := a_j |e_j><e_j|` on `L^2_0(mu_j)`; as an averaged cube operator this is `a_j P_{\{A_j\}} + (1-a_j) P_{\{X_j\}}` (proper atom cube plus full-set cube, the latter zero on `L^2_0`). Thus `t_j=tr K_j=a_j<=a_0=1/2<1`, `||K_j||=a_j`, and `T_1=c0_1(I-K_0)>0` for any `c0_1>0`. Exact cosine geometry gives, on `X_{j-1}`,
`e_{A_j} = c_j e_{A_{j-1}} + s_j w_j` with `w_j` the unit within-block contrast and `c_j^2 = q_{j-1}(1-q_j)/(q_j(1-q_{j-1}))` (verified exactly in `checks.py` S2.03-S2.04). Hence
`P_j K_{j-1} P_j = a_{j-1} c_j^2 |e_j><e_j|`, and `(DEF)` becomes `a_j <= a_{j-1}c_j^2`, which holds since `0<1-delta_j<=1`.

**Exact rung data.** In the basis `(e_{A_{j-1}}, w_j)` plus complementary directions (on which `K_{j-1}` vanishes), direct `2x2` algebra (and the exact trace identities of Sec. 4) gives for every rung `j`:
`A_j^{block} = 1-a_{j-1}c_j^2`, `D_j^{block}=1-a_{j-1}s_j^2`, `C_j^{block}=-a_{j-1}c_js_j`;
`Delta_j = delta_j a_{j-1} c_j^2 |e_j><e_j|`, `N_j = a_{j-1} s_j^2 |w_j><w_j|`;
`beta0_j = (1-a_j)/(1-a_{j-1}c_j^2) = 1 + delta_j a_{j-1}c_j^2/(1-a_{j-1}c_j^2)` (>1 for every `j`),
`kappa_j = a_{j-1}^2 c_j^2 s_j^2 / [(1-a_{j-1}c_j^2)(1-a_{j-1}s_j^2)]` (>0 for every `j`).
Moreover `beta0_j-1 = tr(Delta_j)/(1-a_{j-1}c_j^2)` and `tr(Delta_j)+tr(N_j)=a_{j-1}-a_j`.

**Exact floors and power-law failure.** The products telescope:
`prod_{l=1}^J c_l^2 = (3/4)(J+1)/(2J)`, `prod_{l=1}^J (1-delta_l) = prod_{l=1}^J (l+2)(l+4)/(l+3)^2 = 3(J+4)/(4(J+3))`, hence
`a_J = 9(J+1)(J+4)/[64 J(J+3)] >= 9/64` for all `J>=1`, and `a_j` is nonincreasing with `a_{j-1}>=a_J>=9/64`. Since `c_j^2>=3/4` and `1-a_{j-1}c_j^2<=1`, `1-a_{j-1}s_j^2<=1`,
`kappa_j >= a_J^2 (3/4)(1/j^2) >= (243/16384)/j^2`,   `beta0_j-1 >= delta_j a_J(3/4) >= (27/256)/(j+3)^2`.
Consequently for the dyadic tower scale `n_j=2^j n_0` (`j>=1`),
`n_j^p kappa_j >= n_0^p 2^{pj} (243/16384)/j^2 -> infinity` for every `p>0`,
`n_j (beta0_j-1) >= n_0 2^j (27/256)/(j+3)^2 -> infinity`.
So this single coherent tower violates every level-uniform power-law `(M2)` bound `kappa_j<=K1/n_j^p` (all `p>0`, all `K1`) and every power-law `(M1)` bound `beta0_j<=1+K0/n_j` (all `K0`). It still satisfies the summability hypothesis: by Theorem 1, `sum_j[(beta0_j-1)+kappa_j] <= 6` for `mu=1/2`, `t_0=a_0=1/2`; the certified `J=9` instance (`checks.py` S2) gives `sum kappa_j = 0.137167...<=4`, `sum(beta0_j-1+kappa_j)=0.214190...<=6`, `sum kappa_j/(1-kappa_j)=0.146526...<=8`, and `t_0-t_J=127/384`. The general formulas are rational in `J`, so the construction exists for every depth `J`.

This gives a coherent-tower realization of the qualitative phenomenon behind earlier report's Theorem 2 (a convergent tower violating every power-law `(M1)/(M2)`), now with nested sigma-algebras and shared resampling operators; unlike earlier report's abstract scalar blocks, the present tower is a genuine coherent finite conditional-expectation tower satisfying `(DEF)` at every rung.

---

## 4. Obstruction: the divergent earlier report intermediate-law tower is not coherently realizable

earlier report's Theorem 3 tower has `alpha_j=1`, `beta0_j=1`, and, for `j` in the `ell`-th block `ell^2 <= j < (ell+1)^2` (length `2ell+1`, `ell>=1`), `kappa_j = 1/(ell^2+1)`. Its closure factors satisfy `G_j = 1 + r kappa_j/(1-kappa_j)` and `sum_j kappa_j = infinity`; the block sum is `(2ell+1)/(ell^2+1)`, which equals `3/2` for `ell=1` and is `>=2/ell` for `ell>=2`.

**Corollary 3 (`PROVED`; coherence obstruction to the divergent tower).** No coherent finite SDPI tower satisfying `(DEF)` with `||K_0|| = mu < 1` can have rung invariants equal to the earlier report divergent tower for all rungs. Quantitatively:
- For `mu <= 3/5`, no coherent `(DEF)` tower can realize the first 288 rungs (`ell=1..16`) of that tower. Indeed Theorem 1(5) gives `sum_{j=1}^{288} kappa_j <= (1-mu)^{-2} <= (5/2)^2 = 25/4`, whereas
  `sum_{j=1}^{288} kappa_j >= sum_{ell=1}^{16} (2ell+1)/(ell^2+1) >= 3/2 + 2 sum_{ell=2}^{16} 1/ell = 2H_16 - 1/2 = 2256379/360360 = 6.261458... > 25/4`.
  (`checks.py` S4 certifies `2H_16-1/2 > 25/4` and `2H_15-1/2 <= 25/4` exactly.)
- For every `mu<1`, choosing `L` with `2H_L-1/2 > (1-mu)^{-2}` (possible since `H_L->infinity`) gives the same contradiction on the first `(L+1)^2-1` rungs. Hence the infinite divergent tower has no coherent `(DEF)` realization with `||K_0||<1`.
- Equivalently: any family of coherent `(DEF)` towers whose depths tend to infinity and whose rung invariants approach the divergent tower on longer and longer prefixes must satisfy `||K_0|| -> 1`, i.e. `lambda_max(K_0) -> 1` and the finest fine form `T_1=c0_1(I-K_0)` becomes asymptotically singular (`1-lambda_max(K_0) -> 0`).

**Interpretation.** In the coherent finite conditional-expectation class, the v7 exterior-information inequality plus nested-sigma-algebra consistency is not merely a bookkeeping condition: it pays for the leakage `kappa_j` and the `beta0`-excess out of the exact trace budget `t_0-t_J<=1`. The moment a family of towers spends unbounded total leakage (the divergent tower), coherence forces `||K_0||` to approach 1; this is the precise sense in which the abstract earlier report counterexample cannot be lifted to a coherent tower of finite-state conditional expectations with nondegenerate finest form. By contrast, Sec. 3 shows that the same coherence class still realizes slowly decaying non-power-law leakage `kappa_j ~ j^{-2}` with bounded `||K_0||=1/2`.

---

## 5. Ledger impact for C07-L6 and scope separation

| Item | Before this report | After this report | Label / scope |
|---|---|---|---|
| C07-L6 (SDPI for intermediate non-Wilson block laws and uniformity `(M4)`) | `OPEN`: earlier report gave an abstract scalar-block summability criterion and arbitrary scalar counterexample towers; earlier report claims single-rung 3-point realization and product prefixes, leaving tower-level coherence open. | Coherent finite-tower class characterized: exact trace budget, forced summability with explicit bound `1/(1-mu)+1/(1-mu)^2`, cross-rung identity `B_{c,j}=(c0_j/c0_{j+1})T_{j+1}`, dimension obstruction to scalar rungs, explicit rational coherent tower with all-f power-law `(M1)/(M2)` failure, and obstruction to the divergent earlier report tower (`mu->1` forced). | `PROVED` coherent-class theorem + explicit `COUNTEREXAMPLE` tower + sharp obstruction; actual-Wilson `(M4)` stays `OPEN`. |
| Relation to earlier report / earlier report | earlier report claims the single-rung 3-point realization certificate and product-space `3^k` prefixes; earlier report claims finite measure/Dirichlet invariant constraints. | No duplication: this report neither re-proves the single-rung 3-point certificate nor enumerates Markov/Dirichlet invariants. It proves the multi-rung **coherence** theorem and obstruction; the product `3^k` prefix is not a coherent tower because its coarse law at rung `j` is not the fine law at rung `j+1`. | Distinct method/lane on the same ledger item. |
| C07-L4 / C07-L7 / C07-L8 interfaces | Conditional Cor. 102 chain consumes level-uniform `(M1)-(M4)` or earlier report's summability `(SM)`. | Any coherent finite `(DEF)` tower automatically satisfies `(SM)`, so the conditional Cor. 102 rate applies uniformly in depth with the explicit constant above; no change to the actual-Wilson open leaves. | `PROVED-CONDITIONAL` consumer interface only. |
| Actual 4D SU(2) Wilson `(M1)-(M4)`, `(H1)`, A' | `OPEN`. | Unchanged: all theorems here concern abstract finite coherent conditional-expectation towers. No Wilson measure, Gibbs measure, or continuum limit is constructed. | `OPEN`. |

**Scope guard.** Results in this report are finite-model conditional-expectation algebra and exact rational certificates. They are not actual 4D SU(2) Wilson estimates, not a Wilson mass-gap theorem, and not a claim about the tuned SU(2) tower's intermediate laws. In particular, the trace-budget theorem shows what any actual-Wilson realization would have to violate or degenerate (`||K_0||->1`) if the intermediate laws behaved like the abstract divergent tower; it does not prove or refute actual-Wilson `(M4)`.

---

## 6. Reproducibility and checks

All certified claims are checked by `checks.py` (pure Python 3 standard library, `fractions.Fraction` only, deterministic, reads no files, writes only stdout). Run from this directory:

```sh
python3 checks.py > checks.log 2>&1
```

`checks.log` records **`SUMMARY PASS=188 FAIL=0 TOTAL=188`**. Sections:
- **S0** rational `L^2_0` calculus: mean-zero rational basis, `P_T` idempotence/self-adjointness, rank-one trace on `L^2_0`, full-set cube zero on `L^2_0`, coarse projection, PSD tests.
- **S1** exact trace telescoping identity `tr(Delta_j)+tr(N_j)=t_{j-1}-t_j` and `tr M_j+tr N_j=tr K_{j-1}` on arbitrary rational multi-rung operator chains (no `(DEF)` assumed), plus lift trace equality.
- **S2** explicit rational coherent `(DEF)` tower (depth `J=9`, slack `delta_j=1/(j+3)^2`): positivity and normalisation of weights, exact `c_j^2` cosine identities, per-rung `(DEF)` (`Delta_j,N_j>=0` as `p`-self-adjoint PSD operators), trace budget, closed-form `beta0_j,kappa_j`, theorem inequalities `beta0_j-1<=tr(Delta_j)/(1-a_0)`, `kappa_j<=tr(N_j)/(1-a_0)^2`, total telescoping `t_0-t_J=127/384`, depth-uniform bounds `sum kappa_j<=4`, `sum(beta0_j-1+kappa_j)<=6`, `sum kappa_j/(1-kappa_j)<=8`, lower bounds `kappa_j>=(243/16384)/j^2`, `beta0_j-1>=(27/256)/(j+3)^2`, and power-law growth witnesses.
- **S3** exact rational 3-point-to-2-point gadget sanity check (proper cube weights sum 1; `(DEF)` and trace budget hold).
- **S4** divergent earlier report tower arithmetic: block lower bound `(2l+1)/(l^2+1)>=2/l` (`l>=2`), `LB(16)=2H_16-1/2=2256379/360360>25/4`, `LB(15)<=25/4`, `17^2-1=288` levels, `H_20>7/2`.
- **S5** finite structural checks: dimension counts for the explicit chain, rank-one property of every proper-subset cube on 4 points, convex-combination trace.

Exploratory float scripts were used only to locate the explicit construction and were removed after certification; no certified claim depends on them.

---

## 7. Credit and explicit labels

Internal mathematical inputs credited through the campaign ledger and prior reports (read-only, no files copied): earlier report/earlier report/earlier report sharp block algebra (`delta^2<=alpha*beta*kappa`, exact Gram frontier, `C_B*`, exact-product optimizer); earlier report sharp chain/DAG; earlier report margin envelope and critical-margin phase transition; earlier report hostile audit; earlier report exact summability criterion and rational counterexample towers; earlier report/124/128 optimizers and corrected conditional DAG; earlier report unsubmitted exploration of 3-point conditional-expectation realization and its tower-coherence question; report C07 ledger/lanes/directives; `research/SDPI_H2.md` Sec. 1 and `research/SDPI_GRAM_CLOSE.md` Sec. 4. External context remains as recorded in prior reports (no external files or unlicensed material used; no external 4D weak-coupling Wilson estimate exists in the corpus).

Labels: `PROVED` - Theorem 1 and Corollaries 1-3 (coherent trace-budget theorem, cross-rung identity, dimension obstruction, divergent-tower obstruction), exact closed-form invariants and exact rational identities/bounds verified in `checks.py`; `COUNTEREXAMPLE` - the explicit coherent rational tower violating every all-`f` power-law `(M1)` and `(M2)` bound while satisfying summability; decimals are `NUMERICAL` displays of exact rational brackets; `OPEN` - actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal limit/regularity/nontriviality, mass gap, and continuum existence.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
