# Consumer contract for H2, mass gap and E: actual-Wilson scope, exact constants, and overclaim corrections

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **Card H2:** one-step block algebra `beta <= beta_0/(1-kappa)`, `delta^2 <= alpha*beta*kappa`, exact Gram frontier, sharp closures `C_B*`, `C_B**`, exact dyadic product `Gamma_h^{(p)}`, exact arbitrary-coarse-rate optimizer `R_{h,p}(beta)` and threshold constants are `PROVED` algebra/analysis; the `(H2)_diag` realization and `BP(n_k, R_{h,p}(beta))` output are `PROVED-CONDITIONAL` on the named open Wilson inputs. **Card MG:** literal Cor. 102 and repaired Theorem A'/B2 mass-gap constants are `PROVED-CONDITIONAL`; gap brackets are `NUMERICAL` displays of exact rational enclosures. **Card E:** no arrow from the SDPI Gram / `(H2)` / Cor. 102 chain to `E`; separators and the quoted `E` interface are `QUOTE`/`PROVED` arithmetic in constrained/model classes; actual-Wilson `E` is `OPEN`. **Overclaim register:** new corrections O1-O4 (finite-horizon sharpness wording, the `alpha <= u_0-m` typo, a false half of the inherited saturation-threshold erratum, and truncated gap upper endpoints), plus carried C-1..C-9 and the stale threshold-table row, labelled `ERRATUM` / `COUNTEREXAMPLE` / scope. **Exact certificates:** pure-stdlib `checks.py` gives `153 PASS / 0 FAIL` (see `checks.log`). |
| Scope | Consumer theorem statements, constants, and exact arithmetic only. No actual 4D SU(2) Wilson estimate, mass-gap theorem, existence theorem, or continuum claim is proved. All actual-Wilson measure inputs `(M1)-(M4)`, all-tori `(H1)`, and the diagonal-limit/nontriviality/regularity package remain `OPEN`. No toy, finite-model, scalar-block, or conditional statement is presented as actual-Wilson evidence. |
| Constants | Benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)`, `p=1`, infinite horizon, coarse rate `beta=1/2`: `m_root in (1.400063625031,1.400063625032)`, `varpi0_* in (0.41665562094,0.41665562095)`, `0.06324573184 < Phi_max < 0.06324573190`, `r in (1.714253,1.714254)`, `C_B*(2) in (2.714253,2.714254)`, `C_B*(4) in (1.571417,1.571419)`, `C_B*(8) in (1.244893,1.244894)`, `Gamma_inf(m*) in (6.58788,6.58789)`. Arbitrary-rate instances: `R_{inf,1}(1/4) in (0.0526150,0.0526152)`, `R_{inf,1}(2/5) in (0.0631380,0.0631382)`, `R_{inf,1}(beta)=Phi_max` for `beta >= varpi0_*`. Finite horizon `p=1,h=1`: `R_1(1/2)=1/6`, `R_1(1/4)=3/28`, `R_1(11/20)=99/580`, universal plateau `3-2sqrt2 in (0.171572875,0.171572876)`; `h=2` true `varpi0_* in (0.4867253734,0.4867253758)`. `p=2,h=1`: `R_{1,2}(1/2)=3/10`, `varpi0_*=2/3`, `R_{1,2}(4/5)=1/3`; `K_1^{(2,2)} in (2.362669,2.362670)`. `p=2` infinite benchmark: `0.2539024355355 < Phi_inf < 0.2539024355356`. Gap formulas: `m_*^{Cor102}=16*varpi/(625*e^2*ell)`, `m_*^{imp}=varpi/(16*e^2*ell)=(625/256)m_*^{Cor102}`. Benchmark `ell=2`: `m_*^{Cor102} in (1.0956e-4,1.0957e-4)`, `m_*^{imp} in (2.6748e-4,2.6749e-4)`. Ceilings: `8/(625e^2) < 61407/23338112 < log(3425/3416)`, ratio in `(1.518,1.520)`, `varpi_S=16e^2 log(3425/3416) in (0.3110721,0.3110729) < 1/2`. |
| Files | `REPORT.md`, `CONSUMER_THEOREMS.md`, `checks.py`, `checks.log`, `CLAIM.md`. |
| One-line public summary | Consumer-ready H2, mass-gap and E theorem cards with exact conditional constants, an exact arbitrary-rate optimizer compiler, and a certified scope/overclaim register; every actual-Wilson input remains open. |
| Opening exploited | The prior sharp SDPI Gram chain (cross-leakage, sharp closures, exact-product optimizer, Cor. 102 propagation), the prior consumer theorem cards and errata C-1..C-9, the finite-horizon `n^{-2}` optimizer and its `K_1=1/16` conditional calibration, the corrected DAG and arbitrary-coarse-rate optimizer, the `Theta(4^{-k})` finite-horizon convergence laws, and the prior hostile audits and consumer artifacts. |
| Ledger item moved | `C07-L8` (consumer-ready bridge to E, mass gap and H2 with exact missing Wilson estimates) moves to a certified consumer contract: H2/MG/E cards with scope-locked constants, exact arbitrary-rate/arbitrary-branch consumer compiler, new errata O1-O4, and carried errata; scope enforcement for `C07-L1`/`C07-L7` and consumer-statement audit for `C07-L4`. Actual-Wilson `C07-L1/L2/L3/L5/L6` inputs remain `OPEN`. |

---

## 0. Opening exploited -> result -> ledger status change

**Opening.** The prior sharp chain closed the block algebra, the exact product optimizer, and the conditional Cor. 102 propagation, but the consumer cards in front of downstream users had drifted: the finite-horizon `n^{-2}` optimizer was stated as the best rate in its class without fixing the coarse rate, the corrected-DAG consumer theorem printed an impossible margin hypothesis `alpha <= u_0-m`, an inherited erratum attacking the `h=2` saturation-threshold bracket was itself wrong, and three printed `p=2` gap upper endpoints are slightly below the true values. No machine-checked consumer contract yet existed that separated the proved algebra, conditional consumer theorems, model-class separators, and open actual-Wilson leaves.

**Result.** (i) Exact consumer theorem cards H2, MG and E with every quantifier and constant line-locked; (ii) an exact consumer compiler for `R_{h,p}(beta)` covering arbitrary coarse rate `beta>0`, finite/infinite horizon, `p in {1,2}`, boundary/interior/saturation branches and the `K_1=0` edge; (iii) exact rational enclosures for every quoted constant and gap bracket; (iv) new errata O1-O4 and carried C-1..C-9 plus the stale threshold-table row; (v) an explicit actual-Wilson scope firewall and missing-estimate table; `checks.py` logs `153 PASS / 0 FAIL`.

**Ledger change.** `C07-L8` gains the certified consumer statement/constant sheet and missing-Wilson-estimate table; `C07-L1`/`C07-L7` scope labels are enforced; `C07-L4` consumer wording is corrected. The actual-Wilson leaves `(M1)-(M4)`, all-tori `(H1)`, A', `SC-W`, `FT-W` are unchanged and `OPEN`.

---

## 1. Verdict at a glance

1. **The H2 consumer card is explicit and conditional (`PROVED-CONDITIONAL`).** Under `(H1)` `BP(n_0,beta)` and uniform `(M1)-(M4)` on every split level and intermediate law, choose the exact optimizer of `R_{h,p}(beta)`; then `(H2)_diag` holds with `C_A=u_0+m*`, `C_{B,j}=C_{B,j}^{(p)}(m*)`, and Cor. 102 gives `BP(n_k,R_{h,p}(beta))`. The proved algebra is exact; the measure inputs are `OPEN` for actual Wilson.
2. **The exact arbitrary-rate optimizer is the correct universal consumer rate (`PROVED` algebra).** For `beta>0`, `p in {1,2}`, finite or infinite horizon `h`, with `varpi0_*=1/(u_0+m_root)`:
   `R_{h,p}(beta)=beta/Gamma_h^{(p)}(1/beta-u_0)` for `0<beta<=varpi0_*`, and `R_{h,p}(beta)=1/(u_root*Gamma_h^{(p)}(m_root))` for `beta>=varpi0_*`. At fixed `beta=1/2` it equals the familiar `Phi_h^{(p)*}`; for `beta>1/2` it is strictly larger when the boundary branch moves. `R_{h,p}` is continuous, nondecreasing, strictly increasing on `(0,varpi0_*)`, and constant on `[varpi0_*,infinity)`.
3. **Benchmark constants are certified.** At `(K_0,K_1,n_0,a)=(0,1,2,0)`, `p=1`, infinite horizon: `m_root in (1.400063625031,1.400063625032)`, `varpi0_* in (0.41665562094,0.41665562095)`, `0.06324573184 < Phi_max < 0.06324573190`, `Gamma_inf(m*) in (6.58788,6.58789)`, `r in (1.714253,1.714254)`.
4. **The mass-gap card keeps two constants strictly separate (`PROVED-CONDITIONAL`).** Literal Cor. 102 gives `m_*^{Cor102}=16*varpi/(625e^2 ell)`; repaired Theorem A'/B2 gives `m_*^{imp}=varpi/(16e^2 ell)=(625/256)m_*^{Cor102}`. The two require distinct source frontiers; both require the separate diagonal-limit existence, nontriviality and uniform Z/AC regularity package. At the benchmark `ell=2`: `m_*^{Cor102} in (1.0956e-4,1.0957e-4)`, `m_*^{imp} in (2.6748e-4,2.6749e-4)`.
5. **The E card is a non-implication (`QUOTE`/model-class separators; actual Wilson `OPEN`).** The SDPI Gram / `(H2)` / Cor. 102 / `BP` output gives no implication to `E`; conversely `E`/FVC gives no `(H2)` bound for actual Wilson. Constrained-class separators are exact: closed-flat `D=45 ln 2 > 2/137` (ratio `>2136`) and inert multiplicity `D=15 ln M-14`, which already fails at `M=3` since `15 ln 3-14 > 2/137` (budget `M <= exp(128/137) < 3`). The cross-wall inputs `SC-W` and `FT-W` are `OPEN`.
6. **Four new overclaim corrections are recorded.** O1: the finite-horizon `n^{-2}` `Phi_k^{(2)*}` is the exact best rate only at fixed coarse rate `1/2`; at `varpi0=4/5` the exact rate is `1/3 > 3/10`. O2: the printed consumer hypothesis `alpha <= u_0-m` must be `alpha <= u_0=1+a`, with `m` the optimizer slack. O3: the `h=2` half of the inherited saturation-threshold erratum is false; the printed `h=2` bracket is valid and the true value is `varpi0_* in (0.4867253734,0.4867253758)`. O4: three printed `p=2` gap upper endpoints are truncated below the true values.
7. **Carried errata remain in force.** C-1 general-block Schur inequality (not equality), C-2 printed general-`a` boundary equation, C-3 literal vs repaired gap constants, C-4 three distinct `K_1` thresholds, C-5 crude tower-bound scope, C-6 full-range `(H2)_diag` false conditional on `(GC*)`, C-7 optimizer sharpness class, C-8 infeasible `c=1` no-margin branch, C-9 resolved sector typo, plus the stale threshold-table row `Phi in (0.1491964,0.1491965)` (not `0.149251`).
8. **Actual 4D SU(2) Wilson remains `OPEN`.** No all-`f` level-uniform `(M1)-(M4)`, all-tori `(H1)`, A' package, `SC-W`, `FT-W`, mass gap or continuum statement is proved here. Nothing below is a Wilson theorem at any positive bare coupling.

---

## 2. Actual-Wilson scope firewall

| Scope level | Content | Representative constants / statements | Citation status |
|---|---|---|---|
| `PROVED` algebra/analysis | Block identities, cross-leakage, Gram frontier, sharp closures, exact dyadic product, exact optimizer `R_{h,p}`, threshold equations, ceiling certificate | `delta^2 <= alpha*beta*kappa`; `C_B*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`; `R_{h,p}(beta)` piecewise; `625/256`; `8/(625e^2) < log(3425/3416)` | Safe as algebra, never as a Wilson estimate |
| `PROVED-CONDITIONAL` | `(H2)_diag` realization, `BP(n_k,R_{h,p}(beta))`, MG-1/MG-2 gap statements | Needs `(H1)`, `(M1)-(M4)`, A' package | Must display the frontier |
| `QUOTE` prior-wave | `E` interface, `E <=> FVC` up to dyadic dilation, `C*=1708/25`, `q<=3416/3425`, `E_HYP` vs `E_SEED` | Quoted, not re-proved here | Frontier `OPEN` for actual Wilson |
| Model / testbed / constrained class | Scalar extremizer, 4x4 rational blocks, closed-flat pure-link separator `D=45 ln2`, inert multiplicity, product-Gaussian `C=1`, dense RP Gaussian class, `K_1=1/16` single-edge Hermite calibration | Arithmetic exact inside its class | Never promote to actual Wilson |
| `OPEN` actual-Wilson | `(M1)` all-`f` `beta_0`; `(M2)` all-`f` `kappa`; `(M3)` uniform margin; `(M4)` intermediate-law uniformity; all-tori `(H1)`; A' diagonal limit/nontriviality/regularity; `SC-W`; `FT-W`; mass gap; existence | Exact inequalities in Section 6 | All `OPEN` |

Actual-Wilson note: at `beta_W=0` the product-Haar law gives `beta_0=1` and the conditional chain degenerates with `K_0=K_1=0`, `a=0`; this is a quoted exact point, not a proof at any `beta_W>0`. Corollary 166 supplies only a restricted straight-path diagonal range at coarse rate `1/2`; arbitrary `beta>0` or all-tori `(H1)` is a strictly stronger conditional input.

---

## 3. Consumer-ready theorem cards

### 3.1 Card H2: split inequality, exact product, arbitrary-rate optimizer and `(H2)_diag`

**Theorem H2-1 (one-step algebra and sharp closure; `PROVED`).** Let `T=[[A,C],[C*,D]]>0` on `H_c oplus H_v`, `S=A-CD^{-1}C*>0`, `D_A=D-C*A^{-1}C>0`, and define `alpha=||D_A^{-1}||`, `beta_0=||A^{-1/2}B_cA^{-1/2}||`, `kappa=||A^{-1/2}CD^{-1}C*A^{-1/2}||`, `beta=||B_c^{1/2}S^{-1}B_c^{1/2}||`, `delta^2=||B_c^{1/2}S^{-1}CD^{-1}||^2`. Then `beta <= beta_0/(1-kappa)` and `delta^2 <= alpha*beta*kappa`. For every `C_A>alpha`, with `beta(C_A)=||B_c^{1/2}(A-C(D-C_A^{-1}I)^{-1}C*)^{-1}B_c^{1/2}||`, `T-T_A/C_A-T_B/C_B >= 0` iff `C_B >= beta(C_A)` and `beta <= beta(C_A) <= beta+delta^2/(C_A-alpha)`.
Under `alpha<=u_0=1+a`, `beta_0<=1+K_0/n`, `kappa<=K_1/n`, `n>K_1`, `u=u_0+m`, `m>0`, `r=u/m`, the split inequality holds with
`C_B*(n)=(1+K_0/n)(1+rK_1/(n-K_1))`.
Under `kappa<=K_1/n^2`, `n^2>K_1`, it holds with `C_B**(n)=(1+K_0/n)(1+rK_1/(n^2-K_1))`. Both are sharp over scalar 2x2 blocks (scalar extremizer `(S,alpha,beta_0,kappa,beta,delta^2)=(81/1000,1,11/10,1/10,11/9,11/90)` attains `C_B*=77/60` at `u=3,m=2`; general-block equality of `beta=beta_0/(1-kappa)` is false: rational 4x4 example has `beta=2<8/3`).

**Theorem H2-2 (exact product and arbitrary-coarse-rate optimizer; `PROVED` algebra/analysis).** Fix `p in {1,2}`, horizon `h in {1,2,...,infinity}`, `K_0>=0`, `K_1>0`, `n_0>0` with `n_j^p>K_1` for `j<h`, `n_j=2^j n_0`, `a>=0`, `u_0=1+a`, `m>0`, `u=u_0+m`, `r=u/m`, `x_j=K_1/n_j^p`. Define
`C_{B,j}^{(p)}(m)=(1+K_0/n_j)(1+rK_1/(n_j^p-K_1))`, `Gamma_h^{(p)}(m)=prod_{j=0}^{h-1}C_{B,j}^{(p)}(m)`,
`q_h^{(p)}(m)=((u_0+m)/m) sum_{j=0}^{h-1} (u_0 K_1)/(m n_j^p+u_0 K_1)`.
Then `q_h^{(p)}` is continuous and strictly decreasing, with `q_h^{(p)}(0+)=+infinity`, `q_h^{(p)}(infinity)=0`, hence has a unique root `m_root>0`. Set `u_root=u_0+m_root`, `varpi0_*=1/u_root`. For every coarse rate `beta>0`:
```
R_{h,p}(beta) = max_{m>0} min(beta, 1/(u_0+m)) / Gamma_h^{(p)}(m)
              = beta / Gamma_h^{(p)}(1/beta - u_0),       if 0 < beta <= varpi0_*   (boundary branch; m*=1/beta-u_0, u*=1/beta),
              = 1 / (u_root * Gamma_h^{(p)}(m_root)),     if beta >= varpi0_*       (interior root branch; m*=m_root, u*=u_root).
```
At `beta=varpi0_*` both formulas coincide. `R_{h,p}` is continuous, nondecreasing, strictly increasing on `(0,varpi0_*)` with `d/dbeta log R = (1-q_h^{(p)}(m*))/beta>0`, and constant for `beta>=varpi0_*`. If `K_1=0`, then `Gamma_h^{(p)}(m)=P_h(K_0/n_0)=prod_{j=0}^{h-1}(1+K_0/n_j)` and `sup_m min(beta,1/(u_0+m))/Gamma_h = min(beta,1/u_0)/P_h`; it is attained for `beta<1/u_0` and is a non-attained supremum for `beta>=1/u_0`.
For finite horizon `k`, the exact best rate at fixed `beta=1/2` is `Phi_k^{(p)*}=R_{k,p}(1/2)=max_m min(1/2,1/(u_0+m))/Gamma_k^{(p)}(m)`. The infinite-horizon optimizer evaluated at finite horizon gives a valid lower bound `R_{inf,p}(beta)` but is not the finite-horizon optimum (strict-gap counterexample at `p=2,K_1=11/5,k=2`: finite boundary `m=1`, `Phi_2(1)=621/5642`, infinite optimizer interior `m_inf in (1.033,1.034)`, `Phi_2(129/125)<Phi_2(1)`).

**Theorem H2-3 (`(H2)_diag` realization and consumer output; `PROVED-CONDITIONAL`).** Fix `p in {1,2}`, `h=k>=1` or `h=infinity`, `K_0>=0`, `K_1>0`, `n_0>0`, `a>=0`, `a_0>0`, `ell=n_0 a_0`, `n_j=2^j n_0`, and a coarse rate `beta>0` (for actual Wilson from the restricted Corollary 166 window only `beta=1/2` is currently quoted; arbitrary `beta` is a stronger conditional input). Assume:
- `(H1)` `BP(n_0,beta)` on the coarsest block law (all tori for a full Wilson theorem);
- `(M1)-(M3)` uniformly at every split level `j=1,...,k` and every torus/tuning in the family: `alpha_j<=u_0=1+a`, `beta_{0,j}<=1+K_0/n_{j-1}`, `kappa_j<=K_1/n_{j-1}^p` (for `p=1` or `p=2` by branch), with `K_0,K_1,a` independent of level, torus and tuning;
- `(M4)` the same constants on every intermediate non-Wilson tower law `mu^{(j)}`.
Choose `m*` to be the optimizer of `R_{k,p}(beta)` (boundary `1/beta-u_0` if `beta<=varpi0_*`, else the root) and set `C_A=u_0+m*`, `C_{B,j}=C_{B,j}^{(p)}(m*)`. Then the dyadic split inequalities `S(n_j,n_{j-1};C_A,C_{B,j})` hold for all `j<=k`, every suffix product is bounded by `Gamma_k^{(p)}(m*)`, and Cor. 102 gives `BP(n_k,R_{k,p}(beta))`. If the infinite-horizon optimizer is used, the single rate `R_{inf,p}(beta)` holds uniformly for every `k`. Canonical fixed-margin wording: the hypothesis is `alpha_j<=u_0=1+a`; `u=u_0+m` is the chosen split constant, so `u-alpha_j>=m` is the optimizer slack, not a separately proved margin.

**Certified benchmark constants (`p=1`, infinite horizon, `K_0=0,K_1=1,n_0=2,a=0`, except noted).**

| Quantity | Certified bracket / exact value |
|---|---|
| `m_root` | `(1.400063625031,1.400063625032)` |
| `u_root` | `(2.400063625031,2.400063625032)` |
| `varpi0_* = 1/u_root` | `(0.41665562094,0.41665562095)` and `<1/2` |
| `Phi_max = R_{inf,1}(1/2)` | `(0.06324573184,0.06324573190)` |
| `r*=u_root/m_root` | `(1.714253,1.714254)` |
| `C_B*(2), C_B*(4), C_B*(8)` | `(2.714253,2.714254)`, `(1.571417,1.571419)`, `(1.244893,1.244894)` |
| `Gamma_inf(m*)` | `(6.58788,6.58789)` |
| `R_{inf,1}(1/4)` (boundary `m=3`) | `(0.0526150,0.0526152)` |
| `R_{inf,1}(2/5)` (boundary `m=3/2`) | `(0.0631380,0.0631382)` |
| `K_1^{*,ex,(1)}` (exact boundary switch at `beta=1/2`) | `(0.59417,0.59418)` |
| `n^{-2}` exact switch `K_1^{**,(2)}` | `(2.0834,2.0835)`; refined `(2.08344886,2.08344887)` |
| `K_1=1/2` boundary benchmark `Phi` | `(0.18168631,0.18168632)` |
| `K_1=1,a=1/2` interior benchmark `Phi` | `(0.042163,0.042164)` |
| finite `p=1,h=1`: `R_1(1/2),R_1(1/4),R_1(11/20)` | `1/6`, `3/28`, `99/580` exact; universal `3-2sqrt2 in (0.171572875,0.171572876)`; `varpi0_*=2-sqrt2 in (0.585786437,0.585786438)` |
| finite `p=1,h=2` | root in `(1.05454667,1.05454668)`; `varpi0_* in (0.4867253734,0.4867253758)`; universal rate in `(0.10008785,0.10008883)` |
| `p=2,h=1` | `R_{1,2}(1/2)=3/10`, `varpi0_*=2/3`, `R_{1,2}(4/5)=1/3` exact |
| `p=2,h=2` threshold | `K_1^{(2,2)}=2(sqrt73-5)/3 in (2.362669,2.362670)` |
| `p=2` benchmark rates | `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210` exact; `Phi_inf in (0.2539024355355,0.2539024355356)` |

### 3.2 Card MG: mass gap constants and consumer theorem

**Theorem MG-1 (literal Cor. 102 consumer; `PROVED-CONDITIONAL`).** Assume Theorem H2-3 and separately: (i) Def. 44 diagonal limit existence along the chosen diagonal sequence; (ii) nontriviality `H != C Omega`; (iii) uniform `Z`/AC regularity of canonical smeared observables. Then for every Def. 44 limit, `ker H = C Omega`, `0` is simple, `sigma(H) subset {0} union [m_*^{Cor102},infinity)` with
`m_*^{Cor102}=16*varpi/(625*e^2*ell)`, `ell=n_0 a_0`,
and the finite-torus transfer gap on `Omega^perp` is at least `16*varpi/(625*e^2*n_k)`. Here `varpi=R_{k,p}(beta)` (or `R_{inf,p}(beta)` for the uniform infinite-horizon consumer).

**Theorem MG-2 (repaired Theorem A'/B2 consumer; `PROVED-CONDITIONAL`).** Under the same `BP` output plus the repaired A'/B2 diagonal-limit/nontriviality/Z/AC regularity package,
`m_*^{imp}=varpi/(16*e^2*ell)=(625/256)m_*^{Cor102}`.
The two constants are distinct consumer theorems; citing "Cor. 102" requires `16/625`; citing `1/16` requires repaired A'/B2 side conditions. Do not mix them inside one citation.

**Certified gap brackets (`ell=2`; `varpi` from the indicated consumer).**

| Consumer input | `varpi` | `m_*^{Cor102}` | `m_*^{imp}` |
|---|---|---|---|
| `p=1,inf`, benchmark, `beta=1/2` | `(0.06324573184,0.06324573190)` | `(1.0956e-4,1.0957e-4)` (true `1.0956005e-4`) | `(2.6748e-4,2.6749e-4)` (true `2.6748059e-4`) |
| `p=1,inf`, benchmark, `beta=1/4` | `(0.0526150,0.0526152)` | `(9.11e-5,9.12e-5)` | same ratio `625/256` |
| `p=2,k=1`, benchmark, `beta=1/2` | `3/10` exact | `(5.19687460e-4,5.19687488e-4)` | `(1.26876828e-3,1.26876829e-3)` |
| `p=2,k=2`, benchmark, `beta=1/2` | `9/34` exact | `(4.58547783e-4,4.58547784e-4)` | `(1.11950142e-3,1.11950143e-3)` |
| `p=2,inf`, benchmark, `beta=1/2` | `(0.2539024355355,0.2539024355356)` | `(4.39e-4,4.40e-4)` (true `4.3983306e-4`) | `(1.073e-3,1.075e-3)` (true `1.0738112e-3`) |

**Consumer ceiling and Smith comparison (`PROVED` arithmetic; different object, scale comparison only).** Literal Cor. 102 obeys `m_*^{Cor102}*ell <= 8/(625e^2)=0.00173229...`, strictly below `log(3425/3416)=0.00263119...`; exact certificate `8/(625e^2) < 61407/23338112 = 9/3416 - (1/2)(9/3416)^2 < log(3425/3416)`, ratio in `(1.518,1.520)`. The repaired ideal maximum `1/(32e^2)=0.004229...` exceeds `log(3425/3416)` in principle only if `varpi>=varpi_S=16e^2 log(3425/3416) in (0.3110721,0.3110729)`, below `1/2`; the benchmark `K_1=1` gives `0.063246` and does not reach `varpi_S`. The literal Smith-match threshold `625e^2 log(3425/3416)/16 > 1/2` is unreachable with any Cor. 102 rate `varpi<=1/2`. Reaching Smith at fixed margin needs `K_1` near the boundary threshold (smaller than `0.59417`) or the unproved `c<1` no-margin branch.

### 3.3 Card E: no arrow from the C07 chain; quoted interface

- **Fact E-1 (no arrow).** The SDPI Gram chain, `(H2)_diag`, `BP(n_k,varpi)` and the Cor. 102 / A' gap output provide no implication to `E` (`D_N(h;ell_0)<=2/137` eventually at some admissible `ell_0`), to FVC, to `(B0)` along tuning, or to any transfer thermal/purity bound. Conversely `E`/FVC provides no `(H2)_diag` or `BP` bound for actual Wilson. The two walls are independent; actual-Wilson cross-wall implications `SC-W` and `FT-W` are `OPEN`.
- **Fact E-2 (constrained-class separators; `QUOTE`/`COUNTEREXAMPLE` in model classes only).** `(H2)+BP_loc` does not imply `E`: the closed-flat pure-link model has `(H2)` with `(C_A,C_B,Gamma)=(1,1,1)` and `BP_loc(n_k,1)` yet `D=45 ln2=31.19...>2/137` (ratio `>2136`); inert-label multiplicity gives `D=15 ln M-14+o(1)`, already `M=3` gives `15 ln3-14>2/137` and the budget is `M<=exp(128/137)=2.54545...<3`. Conversely `E`/FVC does not imply `(H2)`: the constrained pure-link 4D gauge construction with product spatial slices and no temporal plaquettes has trivial transfer data and exact `(1,1)` lower splits while the top split coefficient `alpha->infinity` along legal diagonal tori. Neither model is finite-`beta` isotropic 4D Wilson.
- **Fact E-3 (full-range `(H2)_diag`).** Conditional on the quoted UV Gaussian-comparison lemma `(GC*)`, full-range `(H2)_diag` over all `0<=beta_k<=k+2` is false; the viable IR-restricted target is `(H2)_{<=}` or the Smith-matched tower, both `OPEN`.
- **Fact E-4 (quoted `E` interface, not re-proved).** `E`: exists admissible `ell_0,K` with `D_N(h;ell_0)<=2/137` for all `N>=K`. `E <=> FVC` up to dyadic dilation: `FVC=>E` proved; `E=>FVC` on the dyadic box `2^j ell_0` (`j>=12`) conditional on quoted Smith Lemma 10.75, with quoted `C*=1708/25`, `q<=3416/3425`. `E <=> B0` along tuning at the quoted interface. `E_HYP` (terminal clustering at rate `m>0`) and `E_SEED` (`D_N(h;ell_0)<=2/137` eventually) must be kept distinct: `GAP <- {BAL,R47,E_HYP}` and `GAP_SEED <- {BAL,R47,E_SEED}`; all `OPEN` for actual Wilson.
- **Fact E-5 (needed actual-Wilson inputs).** `SC-W` (single-slice/spatial-fibre conditional variance and Schur bounds at all scales/intermediate laws) would be needed for `E/FVC => (H2)`; `FT-W` (finite-box thermal/multiplicity and unique-vacuum trace bounds) for `(H2)/BP_loc => E`; both `OPEN`.

---

## 4. Consumer compiler: worked exact instances

The pure-stdlib functions `q_bounds`, `gamma_bounds`, `rate_bounds`, `gap_bounds` in `checks.py` implement a certified consumer compiler: given `(p,h,K_0,K_1,n_0,a,beta)`, they locate the branch by certified root brackets, output exact rational bounds for `R_{h,p}(beta)`, and propagate to logical gap brackets with `gap_bounds` using exact `e` bounds. Worked outputs (all `ell=2` for gap columns):

| `(p,h,K_0,K_1,n_0,a; beta)` | Branch / regime | Rate `R_{h,p}(beta)` | `m_*^{Cor102}` | `m_*^{imp}` |
|---|---|---|---|---|
| `(1,inf,0,1,2,0; 1/2)` | `beta>varpi0_*`, interior root | `(0.06324573184,0.06324573190)` | `(1.0956e-4,1.0957e-4)` | `(2.6748e-4,2.6749e-4)` |
| `(1,inf,0,1,2,0; 1/4)` | `beta<varpi0_*`, boundary `m=3` | `(0.0526150,0.0526152)` | `(9.11e-5,9.12e-5)` | ratio `625/256` |
| `(1,inf,0,1,2,0; 2/5)` | boundary `m=3/2` | `(0.0631380,0.0631382)` | below benchmark | ratio `625/256` |
| `(1,inf,0,1,2,0; 1)` | interior root plateau | `(0.06324573184,0.06324573190)` | benchmark | benchmark |
| `(1,1,0,1,2,0; 1/2)` | `beta<2-sqrt2`, boundary `m=1` | `1/6` exact | - | - |
| `(1,1,0,1,2,0; 3/5)` | `beta>2-sqrt2`, root `1/sqrt2` | `3-2sqrt2 in (0.171572875,0.171572876)` | - | - |
| `(1,2,0,1,2,0; 1/2)` | `beta>varpi0_*`, interior root | `(0.10008785,0.10008883)` | - | - |
| `(2,1,0,1,2,0; 1/2)` | `beta<2/3`, boundary `m=1` | `3/10` exact | `(5.19687460e-4,5.19687488e-4)` | `(1.26876828e-3,1.26876829e-3)` |
| `(2,1,0,1,2,0; 4/5)` | `beta>2/3`, root `m=1/2` | `1/3` exact | - | - |
| `(2,1,0,1,2,0; 2/3)` | threshold `beta=varpi0_*` | `1/3` exact (both branches) | - | - |
| `(2,2,0,1,2,0; 1/2)` | boundary `m=1` | `9/34` exact | `(4.58547783e-4,4.58547784e-4)` | `(1.11950142e-3,1.11950143e-3)` |
| `(2,inf,0,1,2,0; 1/2)` | boundary `m=1` | `(0.2539024355355,0.2539024355356)` | `(4.39e-4,4.40e-4)` | `(1.073e-3,1.075e-3)` |
| `(1,inf,0,1/2,2,0; 1/2)` | boundary `m=1` | `(0.18168631,0.18168632)` | - | - |
| `(1,inf,0,1,2,1/2; 1/2)` | interior root `m*=(3/2)m_root` | `(0.042163,0.042164)` | - | - |
| `(1,1,1,0,2,0)` `K_1=0` | `beta=1/4`: `1/6`; `beta=3/4`: `1/2`; `beta=1`: sup `2/3` not attained | exact | - | - |

Every rate obeys `0<R_{h,p}(beta)<=beta` and is nondecreasing in `beta`. The compiler does not assert actual-Wilson realizability of any input tuple; it computes only what a certified tuple of `(M1)-(M4)` constants and an `(H1)` coarse rate would force.

---

## 5. Overclaim register and corrections

### 5.1 New corrections (exact certificates in `checks.py`)

| ID | Source wording / issue | Finding and certificate | Corrected statement |
|---|---|---|---|
| **O1** | Finite-horizon `n^{-2}` report calls `Phi_k^{(2)*}` the best rate in the single-`Gamma` finite-horizon class while allowing `(H1)` coarse rate `varpi0>=1/2` | `COUNTEREXAMPLE`/scope: at `p=2,h=1,K_1=1,n_0=2,a=0,beta=4/5`, `q_1(1/2)=1`, `Gamma_1(1/2)=2`, and the exact Cor. 102 rate is `1/3`, while `Phi_1^{(2)*}=R_{1,2}(1/2)=3/10`. `Phi_k^{(2)*}` is exact only at fixed `beta=1/2` | Use `R_{h,p}(beta)` for arbitrary coarse rate; `varpi0>=1/2` is valid only as a lower-bound consumer (rate at least `Phi_k^{(2)*}`), not as sharpness. Actual Wilson supplies only restricted diagonal `beta=1/2` |
| **O2** | Corrected-DAG consumer theorem prints `alpha_j<=u_0-m` | `ERRATUM`: at benchmark `u_0=1,m>1.4`, `u_0-m<0`, impossible; scalar extremizer has `alpha=1=u_0` | Correct hypothesis is `alpha_j<=u_0=1+a`; then `u-alpha_j>=m` for the chosen split constant `u=u_0+m`; `m` is optimizer slack, not a separately proved margin |
| **O3** | Inherited saturation-threshold erratum says the `h=2` printed upper endpoint `0.4867269559` is truncated and true value is `0.486726955912...` | `ERRATUM TO ERRATUM`: `q_2` root satisfies `1.05454667<m_root<1.05454668` (exact cubic `8m^3-7m-2` sign), so `varpi0_*=1/(1+m_root) in (0.4867253734,0.4867253758)`. The printed upper `0.4867269559` is a valid (loose) upper bound. `0.486726955912` is `1/(1+1.05454)`, an endpoint value, not the root value | Keep the `p=1` infinite part: printed `0.4166556209 < varpi0_*` is invalid; repaired bracket `(0.41665562094,0.41665562095)` is valid. Replace the `h=2` part by the true bracket `(0.4867253734,0.4867253758)`; do not cite `0.486726955912` as true `varpi0_*` |
| **O4** | Finite-horizon `n^{-2}` report prints `p=2` gap brackets `m_*^{imp} in (1.26876821e-3,1.26876828e-3)` at `k=1`, `m_*^{Cor102} in (4.58547759e-4,4.58547783e-4)` and `m_*^{imp} in (1.11950136e-3,1.11950142e-3)` at `k=2` | `ERRATUM` (non-load-bearing decimal enclosure): exact `e` bounds give true values `1.268768280343e-3`, `4.585477832017e-4`, `1.119501423832e-3`; all three printed upper endpoints lie strictly below the true values (by `3.4e-13`, `2.0e-13`, `3.8e-12`) | Use rounded-up brackets `m_*^{imp} in (1.26876828e-3,1.26876829e-3)` at `k=1`; at `k=2`, `m_*^{Cor102} in (4.58547783e-4,4.58547784e-4)`, `m_*^{imp} in (1.11950142e-3,1.11950143e-3)`. The `k=1` `m_*^{Cor102}` upper `5.19687488e-4` remains valid |

### 5.2 Carried corrections (re-verified or re-stated from the prior consumer audit)

| ID | Finding | Corrected consumer statement |
|---|---|---|
| C-1 | General-block `beta=beta_0/(1-kappa)` is not an identity: rational 4x4 block has `beta=2<8/3=beta_0/(1-kappa)` (`alpha=4/3,beta_0=2,kappa=1/4`); scalar 2x2 blocks do satisfy equality | Use `beta<=beta_0/(1-kappa)`; closure constants and scalar identities are unaffected |
| C-2 | Printed general-`a` boundary equation evaluates to about `0.3256 != 1` at `a=1/2,K_1=0.0907097`; correct `q(1-a;K_1)=1`, equivalently `y_* S(y_*)=(1-a)/2`, `K_1^{*,ex}=n_0(1-a)/(1+a)y_*` | Use `q(1-a;K_1)=1` and `q(m)=u_0K_1(u_0+m)/m sum_k 1/(m n_0 2^k+u_0K_1)`; the `a=0` formula and numeric table are unaffected |
| C-3 | Literal Cor. 102 (`16/625`) and repaired A'/B2 (`1/16`) constants were presented in one equation | Cite `m_*^{Cor102}` only for Cor. 102 and `m_*^{imp}` only with repaired A'/B2 side conditions; exact ratio `625/256` |
| C-4 | Three distinct `K_1` thresholds conflated: leading surrogate `K_1*=n_0/4` (`0.5` at `n_0=2,a=0`), exact `K_1^{*,ex} in (0.59417,0.59418)`, conservative sufficient `K_rig=(sqrt21-3)/4=0.39564...` | Always name the object; `0.39564 < 0.5 < 0.59417`; never call the conservative number the exact switch |
| C-5 | Crude tower bound requires `4rK_1<n_0`; at benchmark `4rK_1 approx 6.857>2` fails | Use exact `Gamma_inf` product at benchmark; the crude rational bound is small-`rK_1/n_0` only |
| C-6 | Full-range `(H2)_diag` over all `0<=beta_k<=k+2` is false conditional on `(GC*)`; all-tori `(H1)` is unproved | Restrict to IR-restricted `(H2)_{<=}` or Smith-matched tower (both `OPEN`); never cite Cor. 102 as an actual-Wilson gap theorem |
| C-7 | `Gamma_inf` sharpness is only for the independent per-level scalar-bound class `C_{B,j}<=C_B*(n_{j-1})` | State sharpness only for that algebra class; simultaneous actual-Wilson realizability is `OPEN` |
| C-8 | No-margin `C_A^0=1` `c=1` branch (`K_no`, factor `2.94x`) contradicts product-Haar lower bound `alpha>=n/(n+1)+O(beta_W^2)>1-1/n` for every finite `n` | `c=1` is an algebraic benchmark only; viable no-margin Wilson branch needs `alpha<=1-c/n` with `c<1`, which is `OPEN` |
| C-9 | Single-edge sector expression `1/(n'^2+2n'+1)` gives `1/25` at `n'=4`; true `1/(2n'+1)^2=1/81` | Resolved; final formula and `K_1=1/16` calibration unaffected |
| **O5** | Stale threshold-table row at `K_1=0.5941737946` prints `log Gamma=1.208978`, `Phi=0.149251` | Exact boundary value at the threshold is `1/(2 Gamma_inf(1)) in (0.1491964,0.1491965)` (corrected `log Gamma approx 1.209344`); use this value, not `0.149251` |

**Provenance note.** Two prior-wave consumer-card scratch logs did not land as reports; one terminated with a `TypeError` and the other ended `PASS=85 FAIL=1` with its single failure being the `3-2sqrt2` bracket check, which `checks.py` S2.41 passes exactly with the same interval. Neither scratch log is a certificate and neither is relied on here; this consumer contract is computed independently from the primary theorem statements.

---

## 6. Exact missing Wilson estimates (`C07-L8` bridge table)

| Input | Exact consumer-ready statement (uniform in level, torus, tuning, intermediate law) | Status | Known partial facts |
|---|---|---|---|
| `(M1)` | For all coarse gauge-invariant `g`, all intermediate block laws: `beta_{0,j} <= 1+K_0/n_{j-1}`, `K_0` independent of level/torus/tuning | `OPEN` | `beta_0=1` at `beta_W=0`; trial `O(beta_W^2/n^2)` lower bounds; scale-independent top-step `O(beta_W)` bounds only |
| `(M2)` | All-`f` operator bound `kappa_j <= K_1/n_{j-1}` (`p=1`) or `<=K_1/n_{j-1}^2` (`p=2`), uniformly | `OPEN` | Trial scales `delta_trial^2=7 beta_W^2/(256 n^4)+beta_W^4/(256 n^2)+...` are lower bounds; v7 shell `R_{n'}=O(n'^4)` gives only `kappa=O(beta_W^2)`; coherence route needs open `R_coh<=C n'^3` and fibre margin; product-Gaussian `C=1` is a testbed only; dense RP Gaussian is a class counterexample |
| `(M3)` | Fixed margin `alpha_j <= u_0=1+a` with `a>=0` independent of level/torus/tuning; alternate no-margin branch `alpha_j<=1-c/n_{j-1}` with `c<1` | `OPEN` | Strong-coupling top-step gives `alpha<=1+O(beta_W)` scale-independent; `c>=1` is infeasible by `alpha>=n/(n+1)+beta_W^2/(16(n+1)^2)>1-1/n`; `c<1` remains `OPEN` |
| `(M4)` | Uniformity of `(K_0,K_1,a)` and `(M1)-(M3)` on every intermediate non-Wilson block law along tuning | `OPEN` | Not implied by top-step Wilson estimates; full-range over all `beta_k` false conditional on `(GC*)`; only IR-restricted `(H2)_{<=}` or Smith-matched tower viable |
| `(H1)` | Coarse `BP(n_0,beta)` on all relevant tori (actual Wilson currently only `beta=1/2` in restricted Corollary 166 straight-path window: `k>=12`, `0<=beta_k<=k+2`, `2n_0+4<=L_{0,k}<=exp(2^k/(17k))`) | `OPEN` for all tori | Restricted diagonal range only; all-tori needs uniform covariance decay `GS2/(M1)` or `GS2-W`, `OPEN` |
| A' | Def. 44 diagonal-limit existence, nontriviality `H != C Omega`, uniform `Z`/AC regularity for canonical smeared observables | `OPEN` | Separate from H2/BP; existence may come from a separate route; nontriviality and regularity still need proof; no implication from H2 |
| `SC-W` | Single-slice/spatial-fibre conditional variance and Schur bounds at all scales/intermediate laws for actual Wilson | `OPEN` | Needed for `E/FVC => (H2)`; impossible from transfer purity alone by constrained-class separator |
| `FT-W` | Finite-box thermal/multiplicity and unique-vacuum trace bound for actual Wilson | `OPEN` | Needed for `(H2)/BP_loc => E`; impossible from `(H2)+BP_loc+RP+simple vacuum+gap` alone by separators |

**Close/refute criterion.** Proving all-`f`, level-uniform, torus/tuning-uniform `(M1)-(M4)` on actual Wilson intermediate laws, plus all-tori `(H1)` and the A' package, would close the conditional consumer chain to an actual mass-gap theorem; an explicit actual-Wilson or intermediate-law counterexample to any of `(M1)-(M4)` would refute the corresponding branch. Both remain `OPEN`.

---

## 7. Reproducibility and files

`checks.py` is pure Python 3 standard library (`fractions`, `sys`), deterministic, reads no files, and uses exact `Fraction` arithmetic throughout. Infinite sums use exact partial sums plus geometric tail bounds; infinite products use exact partial products times `exp` of a rigorous tail exponent; `e`, `ln 2`, `ln 3`, `log(3425/3416)`, `sqrt2`, `sqrt73` are enclosed by explicit rational series with proved remainders. Run:
```
python3 checks.py > checks.log 2>&1
```
`checks.log` ends `SUMMARY PASS=153 FAIL=0`. Sections: S0 arithmetic/ceiling certificates; S1 block algebra and obstructions; S2 `p=1` finite/infinite optimizer, arbitrary rates, thresholds and `h=1,2`; S3 `p=2` finite/infinite optimizer, threshold table and rate witness; S4 mass-gap constants and corrected gap brackets; S5 sharp-constant classes and carried errata; S6 E separators, scope DAG and O2 check. No seed code is imported and no prior check log is trusted.

Files: `REPORT.md` (this report), `CONSUMER_THEOREMS.md` (compact consumer cards), `checks.py`, `checks.log`, `CLAIM.md`.

Public submission destination: `research/SDPI_CONSUMER_CONTRACT_ACTUAL_WILSON_SCOPE.md`; the permanent integrator owns review, commit and push.

---

## 8. Credit, labels, and scope

Internal mathematical inputs credited through the campaign ledger: sharp SDPI Gram chain, finite-level and finite-horizon optimizers, `K_1=1/16` calibration, `Theta(4^{-k})` convergence laws, corrected 19-node DAG and arbitrary-`varpi0` optimizer, prior consumer theorem cards, hostile audits and consumer artifacts. External context/credit as in the prior sharp-chain reports: Shoal `shoal/yang-mills-mass-gap` issues #8/#11; October 2026 `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` (Apache-2.0, existence only); Alpoge-Sussman cite-only (no licence, no files copied); KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization` (Apache-2.0, strong-coupling area law only); Yi Yu Zenodo 25530047 cite-only. No unlicensed material is reproduced.

Labels: `PROVED` for exact block algebra, exact product optimizer analysis, exact rational/interval certificates and ceiling arithmetic; `PROVED-CONDITIONAL` for the H2 realization, `BP` output, and MG-1/MG-2 gap statements on their named frontiers; `QUOTE` for prior-wave `E` interfaces and constrained-class separators; `NUMERICAL` for decimal displays of exact rational brackets; `ERRATUM`/`COUNTEREXAMPLE` for O1-O5 and C-1..C-9; `OPEN` for all actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality, `SC-W`, `FT-W`, mass gap, existence and Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
