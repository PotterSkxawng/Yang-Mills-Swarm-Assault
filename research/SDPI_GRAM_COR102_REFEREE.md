# Independent replication and referee report: Cor. 102 chain, arbitrary-rate optimizer, and finite-horizon n^{-2} branch

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **Independent replication verdicts.** `PROVED` algebra confirmed: sharp cross-leakage/Gram identities, scalar attainer `77/60`, strict 4x4 Schur gain `2<8/3`, non-scalar gap `beta(2)=6/5<60/49`; exact thresholds `K_1^{*,ex}=0.59417379456375...`, `K_1**=2.08344886399130...`, ratio `3.50646373679...`, `n_0^2` scaling. `PROVED` analysis confirmed: arbitrary-coarse-rate optimizer `max_{m>0} min(varpi0,1/(u0+m))/Gamma_h^{(p)}(m)` with switch `varpi0_*=1/(u0+m_root)`, boundary `m=1/varpi0-u0` below and interior `m_root` above, finite/infinite horizon, `p=1,2`, `K1=0` supremum case; finite-horizon `n^{-2}` optimizer, exact thresholds `K_1^{(k,2)}`, exact rates `3/10, 9/34, 567/2210, 1701/6682`, infinite boundary value `Phi_inf in (0.253902435535564,0.253902435535574)`, calibration `63/130, 3213/6682, 255/514, 52173/105370`, and finite-vs-infinite counterexample `K1=11/5,k=2` (`q_2(1)=2684/2821`, `Phi_2(1)=621/5642>Phi_2(1.032)`, loss `0.0001159926054...`). `PROVED-CONDITIONAL` Cor. 102 consumer confirmed on the named open leaves. **New erratum X2-E1 (`NUMERICAL`, display brackets):** in the finite-horizon `n^{-2}` report and its gap table, 15 of 16 displayed conditional-gap upper endpoints are truncated below the exact upper bound; corrected 1-ulp-ceiling endpoints are supplied below. **Confirmed inherited errata:** stale `varpi0_*` upper endpoint `0.4166556209` (true `0.4166556209471...`, corrected bracket `(0.4166556207,0.4166556210)`); missing DAG edge `NMINUS2_CLOSURE -> EXACT_PRODUCT_FINITE`; finite-horizon sharpness restricted to `varpi0=1/2` (`varpi0=1` gives `1/3>3/10`). `OPEN`: actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality. |
| Scope | Exact Hilbert-block/scalar-block algebra, exact rational/interval certificates, 75-digit Decimal cross-checks, graph certificates, and conditional consumer propagation. No actual 4D SU(2) Wilson estimate, continuum mass gap, existence, or Clay claim is proved or refuted. |
| Constants | `m_root=1.400063625031267...`; `varpi0_*=0.416655620947120...`; `Phi_max=0.063245731871811...`; `Gamma_inf=6.587885199773014...`; `R(1/4)=0.052615077912052...`; `R(2/5)=0.063138093494462...`; `R(0.4166)=0.063245730671156...`; `h=2,p=1 m_root=1.054546675598805...`; `K_1^{*,ex}=0.594173794563752...`; `K_1**=2.083448863991305...`; `K_1**/K_1^{*,ex}=3.506463736794373...`; corrected bracket `varpi0_* in (0.4166556207,0.4166556210)`; corrected gap endpoints in Section 3.3. |
| Files | `REPORT.md` (this report), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=94 FAIL=0`). |
| One-line public summary | Clean-room replication confirms the Cor. 102 optimizer/DAG core and finite-horizon n^{-2} algebra, confirms inherited errata, and records a new display-bracket erratum in 15 conditional-gap upper endpoints (exact values unaffected); actual Wilson inputs remain open. |
| Opening exploited | The corrected Cor. 102 DAG and arbitrary-coarse-rate optimizer report; the finite-horizon `n^{-2}` optimizer report; the hostile audit report; and the core sharp-chain/optimizer/threshold seed reports. Method distinct from all proof lanes: clean-room reimplementation from displayed definitions, independent DFS graph test, rational tail brackets with different indexing/tail estimates, 75-digit Decimal bisection, and corruption tests. |
| Result / ledger item moved | C07-L4 remains `PROVED-CONDITIONAL` with its `PROVED` optimizer core and DAG core independently replicated; the missing finite-`p=2` product edge is confirmed (rank-2-to-3 repair preserves acyclicity). C07-L3 finite-horizon `n^{-2}` algebra remains `PROVED` at `varpi0=1/2`, with new erratum X2-E1 on displayed gap brackets and confirmed sharpness restriction outside `varpi0=1/2`. C07-L1/L5/L6/L8 remain `OPEN` at actual Wilson. |

---

## 1. Opening -> result -> ledger status change

**Opening.** The strongest standing campaign deliverables are (i) the corrected 18-node Corollary 102 dependency graph and exact optimizer for arbitrary coarse rate `varpi0>0` (finite and infinite horizon, `p=1,2`), and (ii) the finite-horizon `n^{-2}` optimizer with certified thresholds, exact rational rates, and a finite-vs-infinite counterexample. The hostile audit had already found several line-locked errata and the stale `varpi0_*` endpoint. As independent referee, the task is to rerun the core checks from scratch, issue pass/fail and scope verdicts, and either confirm survival or produce new explicit errata.

**Result.** A clean-room implementation (`checks.py`, 94 checks, 0 failures, 5 corruption tests that reject perturbed claims) independently reproduces every load-bearing algebraic and certified constant, confirms the optimizer theorem in all regimes, confirms the DAG certificates and the missing-edge repair, and confirms the inherited errata. It additionally finds **X2-E1**: in the finite-horizon `n^{-2}` report's conditional-gap table, 15 of 16 quoted upper endpoints are floors at nine significant digits rather than ceilings, so the strict upper inequalities as printed fail by `~1e-12`; exact values and all optimizer/rate conclusions are unaffected. Corrected ceiling endpoints are listed in Section 3.3.

**Ledger status change.** C07-L4: `PROVED-CONDITIONAL`, independently replicated (optimizer core `PROVED`, acyclic DAG after the known finite-`p=2` edge repair, all actual-Wilson leaves `OPEN`). C07-L3: finite-horizon `n^{-2}` algebra `PROVED` at `varpi0=1/2`; displayed gap-bracket erratum X2-E1 recorded; sharpness for `varpi0>1/2` remains refuted. No open actual-Wilson leaf is closed or newly opened.

---

## 2. Replication method and check inventory

`checks.py` is original pure-stdlib code written from the displayed definitions, not copied from sibling checks. It uses exact `Fraction` comparisons throughout; geometric tail bounds are derived independently; displayed decimals are cross-checked by 75-digit `Decimal` bisection. Sections:

- **A (6 checks):** scalar block formulas from `T=[[A,C],[C,D]]>0`, attainer invariants and Loewner determinant sign across `77/60`, diagonal 4x4 Schur example, non-scalar `beta(2)` gap.
- **B (13 checks):** 18-node DAG node/rank/edge match, strict rank increase, independent DFS 3-colour acyclicity, sink, reachability of every conditional node and open leaf to target, open-leaf non-production, open-leaf antichain, open-measure-ancestor property, pure-algebra sources have no open ancestor, spurious-edge witness `(n=21/20,K1=11/10,r=3/2)` with `C_B**=661` and `C_B*` denominator `-1/20`, and the missing `NMINUS2_CLOSURE -> EXACT_PRODUCT_FINITE` edge (rank `2<3`).
- **C (5 checks):** exact `K_1^{*,ex}` and `K_1**` brackets, ratio, `n_0^2` scaling equality, narrow `K_1**` bracket `(2.08344886,2.08344887)`.
- **D (30 checks):** infinite `p=1` benchmark root `q>1>q` bracket, sharpened plateau `0.06324573184<Phi<0.06324573190`, `varpi0_*` erratum and corrected bracket, boundary rates `beta=1/4,2/5,0.4166`, just-above-threshold interior check, exact derivative identity, `h=1` closed form `3-2sqrt2`, exact rates `1/6,3/28,99/580`, threshold `2-sqrt2`, `h=2` root/threshold/plateau and boundary rate, `K1=0` supremum/non-attainment checks.
- **E (25 checks):** finite `p=2` threshold table `k=1..10`, `k=2` `sqrt73` closed form, exact benchmark rates, strict monotonicity, refined `Phi_inf` bracket, calibration exact values at `n0=2,4`, boundary validity, infinite calibration brackets, systematic 16-endpoint gap-bracket audit and corrected ceilings, exact `K1=11/5,k=2` counterexample, and `varpi0=1` sharpness counterexample.
- **F (11 checks):** 75-digit Decimal confirmations of `m_root`, `Phi_max`, `varpi0_*`, `R(1/4)`, `R(2/5)`, `R(0.4166)`, `h=2 m_root`, `K_1^{*,ex}`, `K_1**`, ratio, and the counterexample loss.
- **G (5 checks):** corruption tests (shifted threshold endpoints, wrong exact rate, shifted universal-rate lower bound, false boundary inequality) must be rejected.

Run `python3 checks.py`; `checks.log` records **94 PASS / 0 FAIL**.

---

## 3. Verdicts on the strongest results

### 3.1 Arbitrary-coarse-rate optimizer and corrected 18-node DAG: PASS, one known edge repair

For `K1>0`, each factor of `Gamma_h^{(p)}` has logarithmic derivative `-u0 K1/[m(m n_j^p+u0 K1)]<0`, so `Gamma_h` strictly decreases. With `D(m)=(u0K1/m) sum_j 1/(m n_j^p+u0K1)` and `q_h^{(p)}(m)=(u0+m)D(m)`, on the region `u0+m>1/varpi0` we have `d/dm log Phi=(q_h^{(p)}(m)-1)/(u0+m)`; hence `Phi` rises to the unique root `m_root` and falls after. On `m<=1/varpi0-u0`, `Phi=varpi0/Gamma_h` rises. The maximizer is therefore `m_root` for `varpi0>=1/(u0+m_root)` and `m=1/varpi0-u0` below; the exact boundary-branch derivative `(1-q_h(m))/varpi0>0` confirms monotone approach to the plateau. `K1=0` gives the stated attained/invariant boundary and non-attained supremum. All regimes (`p=1,2`, finite/infinite horizon) check out. Exact 75-digit values confirm the report's leading decimals:

```
m_root = 1.400063625031267...,   varpi0_* = 0.416655620947120...,
Phi_max = 0.063245731871811...,  Gamma_inf = 6.587885199773014...
```

**Confirmed erratum (inherited E1):** the printed bracket `varpi0_* in (0.4166556207,0.4166556209)` is false at the upper endpoint since `varpi0_*=0.4166556209471...>0.4166556209`; the exact rational check `q(1/0.4166556209-1)<1` independently proves `m_root<1/0.4166556209-1`, hence `varpi0_*>0.4166556209`. Corrected bracket: `(0.4166556207,0.4166556210)`, still `<1/2`.

**DAG survival:** all live edges obey strict rank increase; the graph is acyclic by independent DFS, has a unique sink, every conditional node and open leaf reaches the target, no conditional node produces an open leaf, open leaves form an antichain, every consumer has an open measure ancestor, and pure algebra sources have none. The removed edge `SHARP_CLOSURE -> NMINUS2_CLOSURE` is correctly witnessed by `n=21/20, K1=11/10`. The graph as printed lacks `NMINUS2_CLOSURE -> EXACT_PRODUCT_FINITE`; adding it raises rank `2 -> 3` and preserves acyclicity, so the finite-`p=2` branch is covered only after this repair (or by splitting the finite-product node into `p=1` and `p=2`). The consumer-theorem line `alpha_j<=u0-m` is confirmed inconsistent at the benchmark (`u0=1<m_root`); the correct hypothesis is `alpha_j<=u0 = u-m`, matching the theorem's own closure proof and open-leaf row.

### 3.2 Finite-horizon `n^{-2}` optimizer: PASS algebra at `varpi0=1/2`, sharpness scope restricted

From `x_j=K1/(4^j n0^2)` and `q_k^{(2)}(m)=((u0+m)/m) sum_{j<k} u0 x_j/(m+u0 x_j)`, the finite-horizon algebra is confirmed: `q_k^{(2)}` strictly decreasing, boundary criterion `q_k^{(2)}(m_b)<=1`, threshold brackets `k=1..10` all exact, `K_1^{(1,2)}=4`, `K_1^{(2,2)}=4(sqrt73-5)/6 in (2.362669,2.362670)`, monotone convergence to `K_1**`, exact rational rates `3/10, 9/34, 567/2210, 1701/6682`, `Phi_inf in (0.253902435535564,0.253902435535574)`, calibration values `63/130, 3213/6682, 255/514, 52173/105370`, and the counterexample `q_2(1)=2684/2821<1`, `q_inf(1)>1`, `q_inf(1.033)>1>q_inf(1.034)`, `Phi_2(1)=621/5642`, `Phi_2(1.032)=0.109951359...<Phi_2(1)` with loss `0.0001159926054...`.

**Confirmed scope errata:** the claim that `Phi_k^{(2)*}` is the exact best rate under `varpi0>=1/2` is false; at `p=2,k=1,K1=1,n0=2,a=0,varpi0=1`, `m=1/2,u=3/2` gives `Gamma_1=2` and Cor. 102 rate `(2/3)/2=1/3>3/10=Phi_1^{(2)*}`. The exact best-rate claim holds at `varpi0=1/2` (or for the capped objective). The `m_*^{imp}` constant requires the separate repaired Theorem A'/B2 and Def. 44/regularity hypotheses; literal Cor. 102 yields only `16 varpi/(625 e^2 ell)`. The finite boundary threshold `m_b=1-a` requires `0<=a<1`; at `a=1` it is undefined.

### 3.3 New erratum X2-E1: displayed gap-bracket upper endpoints are truncated

The finite-horizon `n^{-2}` report states that its gap brackets use the certified rational bounds `E_LO=sum_{j=0}^{30}1/j! < e < E_HI=27182819/10^7` and prints strict brackets `(lower,upper)`. Recomputing every endpoint with those exact bounds, all 16 lower endpoints are valid (strictly below the exact lower bounds), but **15 of 16 upper endpoints lie strictly below the exact upper bound** (they are floors at the displayed precision, not ceilings). The sole valid upper endpoint is the `m_*^{Cor102}` entry at benchmark `k=1, ell=2`. The exact values themselves lie only `~1e-13` to `~4e-12` above the printed upper endpoints, so no positivity, optimizer, or conditional-propagation conclusion changes; any strict-bracket citation must use corrected ceilings.

Corrected upper endpoints (replace the printed upper entry; all lower entries stand):

| Row | Quantity | Printed upper | Corrected valid upper |
|---|---|---|---|
| `n0=2,k=1` | `m_*^{Cor102}` | `8.39495172e-4` | `8.39495173e-4` |
| `n0=2,k=1` | `m_*^{imp}` | `2.049548760e-3` | `2.049548761e-3` |
| `n0=2,k=2` | `m_*^{Cor102}` | `8.32962135e-4` | `8.32962136e-4` |
| `n0=2,k=2` | `m_*^{imp}` | `2.033598964e-3` | `2.033598965e-3` |
| `n0=2,inf` | `m_*^{Cor102}` | `8.30795785e-4` | `8.30795786e-4` |
| `n0=2,inf` | `m_*^{imp}` | `2.028310022e-3` | `2.028310023e-3` |
| `n0=4,k=1` | `m_*^{Cor102}` | `4.29702689e-4` | `4.29702690e-4` |
| `n0=4,k=1` | `m_*^{imp}` | `1.049078831e-3` | `1.049078832e-3` |
| `n0=4,k=2` | `m_*^{Cor102}` | `4.28864244e-4` | `4.28864245e-4` |
| `n0=4,k=2` | `m_*^{imp}` | `1.047031847e-3` | `1.047031848e-3` |
| `n0=4,inf` | `m_*^{Cor102}` | `4.28585127e-4` | `4.28585128e-4` |
| `n0=4,inf` | `m_*^{imp}` | `1.046350408e-3` | `1.046350409e-3` |
| `bench k=1,ell=2` | `m_*^{imp}` | `1.26876828e-3` | `1.268768281e-3` |
| `bench k=2,ell=2` | `m_*^{Cor102}` | `4.58547783e-4` | `4.58547784e-4` |
| `bench k=2,ell=2` | `m_*^{imp}` | `1.11950142e-3` | `1.11950143e-3` |

(`bench k=1,ell=2` `m_*^{Cor102}` upper `5.19687488e-4` was already valid and is unchanged.) The systematic audit is encoded in checks E17a-E17c, which assert all lower bounds valid, exactly 15 truncated upper endpoints, and all corrected ceilings strict.

### 3.4 Inherited seed replication

Independently reproduced: scalar identities and attainer `(S,alpha,beta0,kappa,beta,delta^2)=(81/1000,1,11/10,1/10,11/9,11/90)`, frontier `77/60` and determinant signs; strict 4x4 `beta=2<8/3=beta0/(1-kappa)`; non-scalar `beta(2)=6/5<60/49` gap `6/245`; threshold brackets `0.59417<K_1^{*,ex}<0.59418`, `2.0834<K_1**<2.0835`, ratio `(3.506,3.507)`, `n0=4` scaling; refined `K_1** in (2.08344886,2.08344887)`; ceiling certificate `8/(625e^2)<61407/23338112<log(3425/3416)` unchanged from prior audits (not re-derived here beyond endpoint arithmetic).

---

## 4. Scope verdicts

| Ledger item | Referee verdict | Label |
|---|---|---|
| C07-L4 full Cor. 102 chain, sharp constants, non-circular DAG | Core algebra/optimizer and live DAG edges independently replicated; add missing `NMINUS2_CLOSURE -> EXACT_PRODUCT_FINITE`; actual-Wilson leaves `(M1)-(M4)`, all-tori `(H1)`, A' remain open | `PROVED-CONDITIONAL` |
| C07-L3 `n^{-2}` branch, fixed margin, thresholds | Finite-horizon algebra and constants confirmed at `varpi0=1/2`; gap-bracket erratum X2-E1 recorded; sharpness outside `varpi0=1/2` refuted; Wilson instantiation open | `PROVED` algebra / `NUMERICAL` erratum / `OPEN` at Wilson |
| C07-L2 finite-level product optimizer | Confirmed algebra and certified thresholds/rates for `p=2`; Wilson instantiation still requires open `(M1)-(M4)` | `PROVED` algebra / `OPEN` at Wilson |
| C07-L1/L5/L6/L8 actual-Wilson estimates | No all-f level-uniform `(M1)-(M4)`, all-tori `(H1)`, A' diagonal limit/regularity/nontriviality, or continuum/mass-gap theorem supplied or refuted; no toy/finite-model transfer | `OPEN` |

No claim above is an actual 4D SU(2) Wilson theorem. The finite-horizon and arbitrary-rate optimizers calibrate what future all-f bounds would yield.

---

## 5. Reproducibility, labels, credit

`checks.py` is deterministic pure Python 3 standard library, reads no files, and writes only stdout; `checks.log` records `SUMMARY PASS=94 FAIL=0`. Labels: `PROVED` for exact algebra, optimizer analysis, and certified rational bounds; `PROVED-CONDITIONAL` for consumer propagation on named open leaves; `NUMERICAL` for decimal displays and the display-bracket erratum; `COUNTEREXAMPLE`/`ERRATUM` for the finite-vs-infinite optimizer separation, stale endpoint, missing DAG edge, hypothesis typo, sharpness counterexample, and truncation erratum; `OPEN` for all actual-Wilson and continuum inputs. Internal mathematical inputs credited through the campaign ledger and prior reports; external context as recorded there (Shoal `shoal/yang-mills-mass-gap` issues #8/#11; `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6`, Apache-2.0, existence only; Alpoge-Sussman cite-only; KITP statements 3/4; `bharathsrivats/fisher-lorentz-formalization`, Apache-2.0, strong-coupling area law only; Yi Yu Zenodo 25530047 cite-only). No external files or unlicensed material were copied; all code here is original pure-stdlib work.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
