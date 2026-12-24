# Campaign C07 verdict: finite-horizon n^{-2} SDPI Gram optimizer, corrected 19-node Cor. 102 DAG, and actual-Wilson obstruction ledger

## Integrator card

| Field | Content |
|---|---|
| Exact claims / labels | **`PROVED` algebra (accepted earlier report, independently rechecked):** finite-horizon `n^{-2}` optimizer `Phi_k^{(2)}(m)=min(1/2,1/(u_0+m))/Gamma_k^{(2)}(m)`, strictly decreasing `q_k^{(2)}`, exact boundary criterion `q_k^{(2)}(m_b)<=1`, thresholds `K_1^{(k,2)} downarrow K_1^{**,(2)}`, closed forms `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2` and `K_1^{(2,2)}=n_0^2(\sqrt{73}-5)/6` at `a=0`, benchmark `Phi_1=3/10`, `Phi_2=9/34`, `K_1=1/16` calibration `Phi_1=63/130`; **`COUNTEREXAMPLE`:** at `K_1=11/5,k=2` the finite optimizer is boundary `m=1` (`q_2(1)=2684/2821<1`, `Phi_2(1)=621/5642`) while the infinite optimizer is interior (`m_inf in (1.033,1.034)`, `Phi_2(129/125)<Phi_2(1)`). **`PROVED` algebra / `PROVED-CONDITIONAL` (accepted earlier report, independently rechecked and extended by the Chief):** corrected acyclic 19-node DAG (18-node earlier report DAG plus Chief node `EXACT_PRODUCT_FINITE_P2`), exact optimizer of literal Cor. 102 rate `min(varpi0,1/(u_0+m))/Gamma_h(m)` for every `varpi0>0`, both horizons, `p in {1,2}`, saturation `varpi0_*=1/(u_0+m_root) in (0.41665562094,0.41665562095)`, `h=1` law `R_1(beta)=beta(1-beta)/(2-beta)` on `(0,2-sqrt2]` and `3-2sqrt2` above. **`PROVED` exact rational certificates:** `Phi_max in (0.06324573184,0.06324573190)`, `K_1^{*,ex,(1)} in (0.59417,0.59418)`, `K_1^{**,(2)} in (2.08344886,2.08344887)`, ratio in `(3.506,3.507)`, gap ratio `625/256`, ceiling `8/(625e^2)<61407/23338112<log(3425/3416)`. **`ERRATUM` (non-load-bearing, X0-E1):** earlier report printed upper endpoints `varpi0_*<0.4166556209` and `h=2 varpi0_*<0.4867269559` are truncated; true values are `0.416655620947...` and `0.486726955912...`. **`OPEN`:** actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality, C07-L6 intermediate-law uniformity, mass gap. |
| Scope | Exact Hilbert-space block algebra, exact scalar-frontier finite/infinite product optimization, certified rational brackets, and conditional Cor. 102 propagation. No actual 4D SU(2) Wilson estimate, no continuum mass-gap theorem, no existence claim, and no toy/model/finite-horizon result is promoted to all-`f` Wilson. The `K_1=1/16` tables are conditional single-edge Hermite calibrations, not all-`f` operator bounds. |
| Constants | `K_1^{(k,2)}` at `n_0=2,k=1..10`: `4` exact, `(2.362669,2.362670)`, `(2.146730,2.146731)`, `(2.098908,2.098909)`, `(2.087291,2.087292)`, `(2.084408,2.084409)`, `(2.083688,2.083689)`, `(2.083508,2.083509)`, `(2.083463,2.083464)`, `(2.083452,2.083453)`, limit `(2.08344886,2.08344887)`. `K_1^{(k,1)}` at `n_0=2,k=1..8`: `2` exact, `(0.91485,0.91486)`, `(0.72032,0.72033)`, `(0.65118,0.65119)`, `(0.62136,0.62137)`, `(0.60746,0.60747)`, `(0.60074,0.60075)`, `(0.59744,0.59745)`, limit `(0.59417,0.59418)`. `m_root in (1.400063625031,1.400063625032)`, `varpi0_* in (0.41665562094,0.41665562095)`, `h=1 varpi0_*=2-sqrt2 in (0.585786437,0.585786438)`, universal `3-2sqrt2 in (0.171572875,0.171572876)`. Gap constants at `ell=2`: `m_*^{Cor102} in (1.0956e-4,1.0957e-4)`, `m_*^{imp} in (2.6748e-4,2.6749e-4)`, ratio `625/256`. |
| Files | `REPORT.md` (this verdict), `checks.py` (pure Python 3 standard library, deterministic, reads no files), `checks.log` (`SUMMARY PASS=109 FAIL=0`). Campaign ledger/verdict updates: `LEDGER.md`, `LANES.md`, `DIRECTIVES.md`, `DOSSIER.md` under the C07 campaign directory. |
| One-line public summary | Campaign verdict: finite-horizon n^{-2} SDPI Gram optimizer and thresholds certified, Cor. 102 dependency DAG corrected to 19 non-circular nodes with an exact arbitrary-coarse-rate optimizer, one non-load-bearing decimal erratum recorded, and all actual-Wilson inputs confirmed open. |
| Opening exploited | report closure of the sharp SDPI Gram chain (`delta^2<=alpha*beta*kappa`, `C_B*(n)`, `C_B**(n)`, exact optimizers, 11-node DAG, `Phi_max`, `K_1^{*,ex}`, `K_1**`); earlier report finite-horizon `p=1` optimizer and joint `(K_0,K_1)` frontier; earlier report hostile audit (`varpi0` quantifier repair, sharp-constant classes); and the two report first-landed technical reports: finite-horizon `p=2` optimizer (earlier report) and corrected DAG + arbitrary-`varpi0` optimizer (earlier report). |
| Result / ledger item moved | C07-L3: finite-horizon `n^{-2}` branch moves to `PROVED` algebra with `k=1..10` certified thresholds, exact closed forms, benchmark rates, and a strict finite-vs-infinite optimizer counterexample. C07-L4: moves to `PROVED-CONDITIONAL` on a corrected, fully integrated 19-node acyclic DAG with the exact arbitrary-coarse-rate optimizer; the report spurious edge is removed. C07-L2: algebra extended by the finite-horizon `p=2` product and the arbitrary-`varpi0` optimizer. C07-L1/L5/L6/L8 remain `OPEN` at actual Wilson with the exact failing leaves named; earlier report erratum X0-E1 recorded and repaired. |

---

## 1. Verdict at a glance

1. **The finite-horizon `n^{-2}` branch is closed at the algebra/certificate level (`PROVED`).** The accepted earlier report report supplies the exact finite-horizon optimizer for `C_B**(n_j)=(1+K_0/n_j)(1+rK_1/(n_j^2-K_1))`: `q_k^{(2)}(m)=((u_0+m)/m) sum_{j<k} u_0 x_j/(m+u_0 x_j)` with `x_j=K_1/(4^j n_0^2)` is strictly decreasing, so the optimizer is the boundary `m_b=1-a` iff `q_k^{(2)}(m_b)<=1`, otherwise the unique root `q_k^{(2)}(m)=1`. Thresholds satisfy `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2`, `K_1^{(2,2)}=n_0^2(\sqrt{73}-5)/6` at `a=0`, `K_1^{(k,2)} downarrow K_1^{**,(2)}`, and the certified `k=1..10` brackets are re-verified independently in Chief certificate S3.
2. **The infinite optimizer is strictly suboptimal at finite scale (`COUNTEREXAMPLE`).** At `p=2,n_0=2,K_1=11/5,k=2`, exact arithmetic gives `q_2^{(2)}(1)=2684/2821<1`, hence boundary `m_2^*=1` with `Phi_2(1)=621/5642`, while the infinite-horizon optimizer is interior (`q_inf(1)>1`, `q_inf(1.033)>1`, `q_inf(1.034)<1`) and `Phi_2(129/125)<621/5642`. Chief S5 reproduces each inequality exactly.
3. **The Cor. 102 dependency graph is corrected and fully integrated (`PROVED-CONDITIONAL`).** earlier report removes the non-logical edge `SHARP_CLOSURE -> NMINUS2_CLOSURE` (witness `n=21/20,K_1=11/10,r=3/2`: `C_B**=661`, `n-K_1=-1/20<0`) and supplies an 18-node DAG. The Chief integrates the accepted finite-horizon `p=2` product as node `EXACT_PRODUCT_FINITE_P2` (fed only by `NMINUS2_CLOSURE`, feeding `ARBITRARY_VARPI_OPT` and `COR102_BOOTSTRAP_REPAIRED`), giving a certified 19-node DAG: every edge strictly increases rank, Kahn visits all 19 nodes, the target is a sink, open leaves form an antichain, no conditional node produces an open leaf, and every consumer has an open measure-leaf ancestor (Chief S0).
4. **The literal Cor. 102 rate is optimized for every coarse accuracy `varpi0>0` (`PROVED` algebra, conditional consumer).** earlier report proves the exact saturation threshold `varpi0_*=1/(u_0+m_root)` and the boundary/interior closed form for `p=1,2` at finite and infinite horizon; at `h=1` the exact rate is `R_1(beta)=beta(1-beta)/(2-beta)` on `(0,2-sqrt2]` and `3-2sqrt2` above. The benchmark universal bracket is sharpened to `0.06324573184<Phi_max<0.06324573190` (Chief S4). Sharp-constant classes stay separated: literal Cor. 102 level-uniform single-`Gamma` `Phi_max`; constant-`C_A` Theorem 101 `0.1103821305...`; level-dependent Theorem 101 `1/U in (0.1166251783,0.1166251784)`; finite `k=1` `1/6`.
5. **One non-load-bearing erratum in the accepted earlier report report (`X0-E1`).** Its printed upper decimal endpoints for the saturation threshold are truncated: `1/(1+m_root)=0.416655620947...` does not lie below `0.4166556209`, and the `h=2` value `0.486726955912...` exceeds `0.4867269559`. The report's own checks only verify `0.4166<varpi0_*<0.4167`; all structural conclusions (`varpi0_*<1/2`, saturation classification) survive. Repaired rational brackets are certified in Chief S6 and replace the printed ones in the verdict card.
6. **Actual 4D SU(2) Wilson remains `OPEN`.** No all-`f` level-uniform actual-Wilson bound `(M1)-(M4)`, all-tori `(H1)`, or A' diagonal-limit/regularity/nontriviality statement is proved or refuted by any accepted report result. C07-L6 (intermediate non-Wilson laws) remains `OPEN` with no report claim; it is the primary next-wave target.

---

## 2. Chief independent certificate (`checks.py`, 109 PASS / 0 FAIL)

`checks.py` is pure Python 3 standard library, deterministic, reads no files, and uses exact `Fraction` arithmetic; every infinite sum/product uses an explicit rational geometric-tail bound. `checks.log` records **109 PASS / 0 FAIL**. Sections:

- **S0 - DAG (15 checks).** 19-node corrected DAG, rank certificate, Kahn acyclicity, sink, conditional/open-leaf reachability, open-leaf antichain, open-ancestor condition, the finite-`p=2` node feeding rule, the spurious-edge witness, and legacy 11-node acyclicity.
- **S1 - Block algebra (6 checks).** Scalar extremizer `(S,alpha,beta0,kappa,beta,delta^2)=(81/1000,1,11/10,1/10,11/9,11/90)`, `C_B*=77/60`, Loewner determinant signs, strict 4x4 Schur counterexample `beta=2<8/3`, non-scalar gap `beta(2)=6/5<60/49` with gap `6/245`.
- **S2 - Infinite thresholds (8 checks).** `K_1^{*,ex,(1)} in (0.59417,0.59418)`, `K_1^{**,(2)} in (2.0834,2.0835)` and refined `(2.08344886,2.08344887)`, ratio in `(3.506,3.507)`, `n_0^2` scaling at `n_0=4` in `(8.3336,8.3340)`, `K_1=1` and `K_1=1/16` positioning.
- **S3 - Finite thresholds (29 checks).** Exact finite partial-sum sign checks for `p=1` `k=2..8` and `p=2` `k=2..10`, exact `k=1` thresholds `2` and `4`, `sqrt(73)` bracket and quadratic identity for `k=2,p=2`, strict monotonicity in `k`, and exact termwise separation `K_1^{(k,2)}>K_1^{(k,1)}` for all certified `k`; `K_1=1` is boundary for every finite `p=2` horizon and interior for `p=1` from `k=2`.
- **S4 - Benchmark and Cor. 102 constants (12 checks).** `q(1.400063625)>1>q(1.400063626)`, `Phi_max in (0.063245731,0.063245733)` and sharpened `(0.06324573184,0.06324573190)`, `e` bracket, gap constants `(1.0956e-4,1.0957e-4)` and `(2.6748e-4,2.6749e-4)` at `ell=2`, ratio identity `625/256`, ceiling certificate, Smith-match thresholds.
- **S5 - Obstructions and earlier report counterexample (15 checks).** `C_B^{min}=299/99` vanishing margin, `C_A^0=1` obstruction, `q_2^{(2)}(1)=2684/2821`, `Phi_2(1)=621/5642`, `Phi_2(129/125)<Phi_2(1)`, `K_1=11/5` between the infinite and `k=2` thresholds, infinite-optimizer interior bounds, exact benchmark rates `3/10`, `9/34`, and `63/130`.
- **S6 - Arbitrary-`varpi0` constants and erratum (12 checks).** Refined `m_root` bracket, repaired `varpi0_*` bracket, refutation of the truncated earlier report upper bound, survival of `0.4166<varpi0_*<0.4167` and `varpi0_*<1/2`, `sqrt(2)` bracket, `h=1` optimizer/threshold and rational rate values, universal `3-2sqrt2`, and the `h=2` root bracket via `8m^3-7m-2=0`.

---

## 3. Accepted report results integrated

### 3.1 Finite-horizon `n^{-2}` optimizer (accepted from earlier report; rerun `126 PASS / 0 FAIL`)

Setting `n_j=2^j n_0`, `u_0=1+a`, `m>0`, `u=u_0+m`, `r=u/m`, `K_1>0`, `n_0^2>K_1`, `x_j=K_1/(4^j n_0^2)`:

`Gamma_k^{(2)}(m)=prod_{j=0}^{k-1}(1+K_0/n_j)(1+r x_j/(1-x_j)) = P_k(K_0/n_0) H_k^{(2)}(m)`,
`Phi_k^{(2)}(m)=min(1/2,1/(u_0+m))/Gamma_k^{(2)}(m)`,
`q_k^{(2)}(m)=((u_0+m)/m) sum_{j=0}^{k-1} u_0 x_j/(m+u_0 x_j)`.

`q_k^{(2)}` is strictly decreasing with `q_k^{(2)}(0+)=+infinity` and `q_k^{(2)}(infinity)=0`; for `u>2` `d/dm log Phi_k^{(2)}=(q_k^{(2)}-1)/(u_0+m)`, while for `a<1,m<=m_b=1-a` `Phi_k^{(2)}=1/(2 Gamma_k^{(2)})` increases in `m`. Hence boundary `m_b` is optimal iff `q_k^{(2)}(m_b)<=1`, otherwise the unique root. Thresholds `K_1^{(k,2)}` solve `q_k^{(2)}(m_b)=1`, obey `K_1^{(1,2)}=n_0^2(1-a)^2/u_0^2`, `K_1^{(2,2)}=n_0^2(\sqrt{73}-5)/6` at `a=0`, and decrease to `K_1^{**,(2)}`; `Phi_k^{(2)*}` strictly decreases to `Phi_inf^{(2)*}`.

Certified `K_1^{(k,2)}` at `n_0=2,a=0` (Chief S3 rechecks every bracket by exact rational partial sums `sum_{j<k} c/(4^j+c)` with `c=K_1/4`):

| `k` | bracket | `k` | bracket |
|---:|---|---:|---|
| 1 | `4` exact | 6 | `(2.084408, 2.084409)` |
| 2 | `(2.362669, 2.362670)` | 7 | `(2.083688, 2.083689)` |
| 3 | `(2.146730, 2.146731)` | 8 | `(2.083508, 2.083509)` |
| 4 | `(2.098908, 2.098909)` | 9 | `(2.083463, 2.083464)` |
| 5 | `(2.087291, 2.087292)` | 10 | `(2.083452, 2.083453)` |
| | | `infinity` | `(2.08344886, 2.08344887)` |

At the benchmark `(K_0,K_1,n_0,a)=(0,1,2,0)` the boundary `m=1` is optimal for every `k` and at infinity, giving exact rational `Phi_1=3/10`, `Phi_2=9/34`, `Phi_3=567/2210`, decreasing to `Phi_inf=0.253902435535...`. At the single-edge calibration scale `K_1=1/16`, `Phi_1=63/130` (`n_0=2`) and `255/514` (`n_0=4`) are exact; these are conditional calibrations, not Wilson estimates.

### 3.2 Finite-vs-infinite optimizer counterexample (earlier report; Chief S5)

At `p=2,n_0=2,K_0=0,a=0,k=2,K_1=11/5`, `x_0=11/20`, `x_1=11/80`, `q_2^{(2)}(1)=2(11/31+11/91)=2684/2821<1`, so the finite optimizer is the boundary `m_2^*=1` with `Gamma_2=(31/9)(91/69)=2821/621` and `Phi_2(1)=621/5642`. Exact partial sums plus geometric tails give `q_inf^{(2)}(1)>1`, `q_inf^{(2)}(1.033)>1`, `q_inf^{(2)}(1.034)<1`, so the infinite-horizon optimizer is interior in `(1.033,1.034)`. Since `K_1^{**,(2)}<11/5<K_1^{(2,2)}` and `q_2^{(2)}(m)<q_2^{(2)}(1)<1` for `m>1`, `Phi_2` decreases on `(1,infinity)`, and exact evaluation gives `Phi_2(129/125)<621/5642=Phi_2(1)`. Thus the infinite-horizon optimizer loses at least `1.15e-4` in rate at horizon `2`.

### 3.3 Corrected DAG and arbitrary-coarse-rate optimizer (accepted from earlier report; rerun `73 PASS / 0 FAIL`; Chief extension)

earlier report's 18-node DAG has nodes `BLOCK_LEMMA`, `SCHUR_GRAM`, `OPEN_M1..M4`, `OPEN_H1`, `OPEN_A_PRIME`, `MARGIN_ENVELOPE`, `SHARP_CLOSURE`, `NMINUS2_CLOSURE`, `CRITICAL_CLOSURE`, `EXACT_PRODUCT_INF`, `EXACT_PRODUCT_FINITE`, `ARBITRARY_VARPI_OPT`, `COR102_BOOTSTRAP_REPAIRED`, `TOWER_GAP`, `TARGET_4D_SU2`. The Chief adds `EXACT_PRODUCT_FINITE_P2` to represent the accepted finite-horizon `p=2` product; its producers are `NMINUS2_CLOSURE` only and it feeds `ARBITRARY_VARPI_OPT` and `COR102_BOOTSTRAP_REPAIRED`. The 19-node certificate passes all graph checks (S0). The removed edge `SHARP_CLOSURE -> NMINUS2_CLOSURE` was non-logical: `n=21/20, K_1=11/10, r=3/2` gives `n^2-K_1=1/400>0` and `C_B**(n)=1+(3/2)(11/10)(400)=661`, while `n-K_1=-1/20<0`.

For arbitrary `varpi0>0`, the literal Cor. 102 rate `min(varpi0,1/(u_0+m))/Gamma_h(m)` has exact optimizer: boundary `m=1/varpi0-u_0` (`u=1/varpi0`) when `varpi0<=varpi0_*=1/(u_0+m_root)` and the unique root `q_h(m)=1` when `varpi0>=varpi0_*`, for `p=1,2` and finite or infinite `h`; the degenerate `K_1=0` case is included. At benchmark `p=1,infinite`: `m_root in (1.400063625031,1.400063625032)`, `varpi0_* in (0.41665562094,0.41665562095)`. At `h=1`: `m_root=1/sqrt2`, `varpi0_*=2-sqrt2 in (0.585786437,0.585786438)`, and the exact finite-horizon rate law is `R_1(beta)=beta(1-beta)/(2-beta)` for `0<beta<=2-sqrt2` and `3-2sqrt2` for `beta>=2-sqrt2`. At `h=2`, the cubic `8m^3-7m-2=0` has its root in `(1.05454667,1.05454668)` and `varpi0_*=1/(1+m_root)` lies in `(0.4867245868,0.4867269559)`.

---

## 4. Campaign control, lane adjudication, and errata

- **Ledger/board repair (D-1).** The seeded ledger listed computation/audit slots against C07-L5..L8; the Chief corrected the owner column to match the lane board (L1: earlier report/129; L2: earlier report/130; L3: earlier report/131 plus earlier report; L4: earlier report/123/132; L5: earlier report; L8: earlier report/136/139).
- **Overlap split (D-3).** earlier report owns the literal Cor. 102 DAG and arbitrary-`varpi0` optimizer for `p in {1,2}`; earlier report owns the general `p>0` phase diagram and scale-resolved Theorem 101 recurrence.
- **Duplicate redirect (D-9).** earlier report landed the finite-horizon `p=2` optimizer and `k=1..10` table first; earlier report is redirected to the distinct C07-L1 trial necessary-budget table plus independent cross-check. earlier report retains the distinct `Theta(4^{-k})` asymptotics.
- **Schema erratum X0-E1 (new).** As in Section 1(5): repaired brackets `varpi0_* in (0.41665562094,0.41665562095)` and `h=2 varpi0_* in (0.4867245868,0.4867270)`; the refuted printed upper bounds are recorded, not silently overwritten.
- **Chief DAG integration C-1.** Addition of `EXACT_PRODUCT_FINITE_P2`; no rank or acyclicity violation, and the finite `p=2` branch is now represented in the corrected DAG.
- **Inherited earlier report errata carried as adjudicated.** `varpi0` quantifier repair X1-E1; `p=2` first-order exchange `2K_0/n_0+8K_1/(3n_0^2)`; stale threshold-table row at `K_1=0.5941737946` (`Phi in (0.1491964395,0.1491964396)`, not `0.149251`); `beta<=beta0/(1-kappa)` inequality not identity; branch-indexed thresholds `K_1^{**,(p)}`; ceiling scope `varpi0<=1/2` or `C_A>=2`; `m_*^{imp}` attribution to repaired Theorem A'/B2; `K_1=0,a>=1` supremum not attained; restricted Cor. 166 range.
- **Canonical fixed-margin wording.** The closure consumes `alpha<=u_0=1+a` with `u=u_0+m`, `m>0`; reports writing `alpha<=1+a-m` must clarify that `m` is optimizer slack, not a separately proved margin.

---

## 5. Ledger adjudication (C07)

| Item | Status at checkpoint | Reason / exact open leaf |
|---|---|---|
| L1: actual-Wilson all-f level-uniform Gram inequality and `(M1)-(M4)` | `OPEN` (actual Wilson); algebra `PROVED` | Algebra chain proved and extended; exact failing leaves remain all-f `(M1)` `beta0<=1+K0/n`, `(M2)` `kappa<=K1/n` or `K1/n^2`, `(M3)` fixed margin `alpha<=1+a` (`a>=0` uniform), `(M4)` intermediate-law uniformity. `C_A^0=1` and vanishing margin stay obstructed. |
| L2: cross-leakage and optimized `K_0,K_1`; finite-n exact product optimizer and Wilson instantiation | algebra `PROVED`; Wilson instantiation `OPEN` | Infinite and finite-horizon `p=1` optimizers (earlier report), finite-horizon `p=2` optimizer (earlier report), and exact arbitrary-`varpi0` optimizer (earlier report) accepted; cross-leakage and strictness witnesses rechecked (Chief S1). Wilson instantiation needs `(M1)-(M4)`. |
| L3: `n^{-2}` branch, fixed margin `(M3)`, boundary thresholds with exact constants | algebra + certified thresholds `PROVED`; Wilson `OPEN` | Finite-horizon `n^{-2}` optimizer, `K_1^{(k,2)}` table `k=1..10`, exact closed forms, benchmark rates, and finite-vs-infinite counterexample accepted (earlier report; Chief S3/S5). Infinite thresholds and scaling rechecked (S2). Fixed-margin `C_A^0=1` obstruction and vanishing-margin family stand (S5). All-f `kappa<=K_1/n^2` and `(M3)` on Wilson remain `OPEN`. |
| L4: full Cor. 102 chain with sharp constants and a non-circular DAG | `PROVED-CONDITIONAL` | Corrected 19-node acyclic DAG (Chief S0), arbitrary-`varpi0` optimizer (earlier report; Chief S6), sharpened `Phi_max` bracket, class-indexed sharp constants, and gap/ceiling certificates (Chief S4). Only open leaves are `(H1)`, `(M1)-(M4)`, and A'. No algebraic leaf remains. |
| L5: coarse `(H1)` all tori and A' diagonal limit, regularity, nontriviality | `OPEN` | Restricted Cor. 166 straight-path window only; all-tori `(H1)` and Def. 44 A' existence/nontriviality/regularity unproved. earlier report boundary-case search in progress. |
| L6: SDPI for intermediate non-Wilson block laws and uniformity `(M4)` | `OPEN` | Exact only for product Haar/Haar refinements; top-step Wilson estimates are scale-independent and do not iterate; no report claim landed. Primary next-wave target. |
| L7: finite-n/Gram/Gaussian/character testbeds and separators | `PROVED` testbeds; scope-separated | Scalar extremizer, 4x4 Schur counterexample, non-scalar gap, vanishing-margin family, and conditional `K_1=1/16` calibration carry explicit model/conditional labels; no toy-to-Wilson transfer. earlier report finite-state/finite-group testbeds in progress. |
| L8: bridge to C05/C06/C08/E and exact missing Wilson estimates | `OPEN` (as Wilson estimate); consumer cards in progress | Exact missing estimates are `(H1)` all-tori, `(M1)-(M4)`, and A' diagonal limit/nontriviality/regularity. earlier report/136 consumer cards and overclaim register in progress and must use class-indexed constants. |

---

## 6. Remaining OPEN items, next-wave target, credit, labels

**OPEN:** actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality, C07-L6 intermediate-law uniformity, mass gap/continuum. **Next-wave target:** (i) construct an explicit non-Wilson intermediate block law/tower violating any candidate all-f `(M1)-(M3)` bound (or prove the uniform split estimate); (ii) extend `(H1)` beyond the straight-path Cor. 166 window; (iii) integrate pending report asymptotics (`Theta(4^{-k})` for the finite `p=2` threshold), Sturm/asymptotic certificates, testbeds, hostile audit/replication, and consumer cards once submitted.

**Credit.** Accepted earlier report and earlier report results are credited to their authors; the Chief contribution is the independent verdict certificate, the 19-node DAG integration, the erratum X0-E1, and the campaign adjudication. Prior-wave algebra/optimizer/audit inputs are credited through the campaign ledger and prior reports; no external code or unlicensed material was copied. **Labels:** `PROVED` for exact algebra and certified rational inequalities; `PROVED-CONDITIONAL` for the Cor. 102 consumer chain; `NUMERICAL` for decimal displays of exact bracketed values; `COUNTEREXAMPLE` for strict counterexamples; `ERRATUM` for X0-E1; `OPEN` for all actual 4D SU(2) Wilson and continuum targets.

---

## 7. Final integration addendum (post-checkpoint sibling reports landed)

After the checkpoint above, the remaining C07 reports landed and were integrated into the campaign ledger/dossier. All check logs below are the submitting slots' logged runs (Chief certificate remains 109 PASS / 0 FAIL).

| Report | Logged checks | Accepted contribution | Ledger effect |
|---|---|---|---|
| earlier report general-`varpi0` phase diagram and Theorem 101 | 70 PASS | Exact optimizer `m**=max(m_M,m_k*)`, general `p>0` phase diagram, Theorem 101 arbitrary-`varpi0` recurrence, rational-certified counterexamples to the constant-`1/2` cap | C07-L4/L3/L7: `PROVED` algebra, consistent with earlier report on `p in {1,2}` |
| earlier report Gaussian quadratic-singlet inheritance | 23 PASS | `A(Q)=6(1-c^2)`, `E'(Q)=6 n'^{-4} sum_x(1-p_x^2)`, `A(Q)/E'(Q) >= (1/2) A(phi)/E'(phi)`; straight-path free-Maxwell `L^2` SDPI obstruction survives in first gauge-invariant colour-singlet chaos sector; `B_high=29/96`, `V_low/k^2=29/24` | C07-L1: failing lemma for linearised Gaussian free-Maxwell baseline `(G0)` only; actual Wilson `(M1)-(M4)` still `OPEN` |
| earlier report finite-horizon `n^{-2}` convergence laws | 115 PASS | Exact `Theta(4^{-k})` law for threshold gap with `C_2(a)=4 kappa_inf/(3 sum_l 4^l/(4^l+s kappa_inf)^2)`; at `(a,n_0)=(0,2)`, `C_2(0) in (0.981971633,0.981971635)`; interior optimizer gap `Theta(4^{-k})`; rate gap `Theta(4^{-k})` if `K_0=0` and `Theta(2^{-k})` with constant `2K_0/n_0` if `K_0>0` | C07-L3: sharpened from table/monotone limit to exact convergence laws |
| earlier report trial-budget table | 68 PASS | Duplicate `p=2` table agrees with earlier report (new `a=1/2` value `K_1^{(2),2}(2,1/2)=(-30+2sqrt337)/21=0.3197675953...`); distinct Wilson trial necessary-budget table | C07-L1: trial lower-bound budget only, never an upper bound; duplicate table not counted as new move (D-9) |
| earlier report second-order constants and testbeds | 247 PASS | Certified `a`-grid `K_1^{**}(a,2)` (width `5e-12`), strict monotonicity in `a`, budget brackets `K_1^{1/5} in (1.334054,1.334059)`, `K_1^{1/8} in (1.943328,1.943333)`, `K_1^{1/16} in (2.694618,2.694622)`; repaired strict-dominance proof (earlier report Theorem 3(5) dropped `(1-a)` factor); `Z/4` finite-group convolution testbeds | C07-L3/L7: `PROVED` algebra/testbeds, scope-separated |
| earlier report hostile audit | 117 PASS | Confirms arbitrary-rate optimizer and DAG core; errata E1-E8 (below); C07-L1 `OPEN` | C07-L4 survives `PROVED-CONDITIONAL`; C07-L3 sharpness only at `varpi0=1/2` |
| earlier report clean-room replication | 94 PASS | Independently reproduces thresholds `K_1^{*,ex}=0.59417379456375...`, `K_1**=2.08344886399130...`, ratio `3.50646373679...`, `Phi_max=0.063245731871811...`, finite `p=2` algebra and counterexample; X2-E1 display-bracket erratum; 5 corruption tests reject perturbed claims | C07-L4/L3 replicated; actual Wilson `OPEN` |
| earlier report coarse-`(H1)` boundaries | 77 PASS | Product Haar satisfies all-tori `(H1)` (`varpi0=1`) and exact `(H2)` (`C_A=C_B=1`) and `BP(n_k,1)`, yet canonical bounded-stencil fields admit no nontrivial Def. 44 limit (trichotomy); small-`k` corridor boundary sharpened | C07-L5: nontriviality logically independent of `(H1)+(H2)+BP`; all-tori `(H1)` and A' remain `OPEN` |
| earlier report three-consumer bridge | 73 PASS | Theorem 101 sharp-rate budget frontier, 27-node acyclic three-consumer DAG, repaired cross-campaign interface, missing-hypothesis ledger | C07-L8: consumer packaging; mass-gap route/Smith `E` implication not claimed |
| earlier report consumer cards and overclaim register | 90 PASS | Cards H2/MG/E with exact arbitrary-`varpi0`, finite-horizon, both-branch constants; 8-item errata/overclaim register | C07-L8: consumer-ready; actual Wilson `OPEN` |
| earlier report scout openings map | 83 PASS | Source-locked openings map and five concrete attacks (general-block summability, all-chaos Gaussian coherence/extremizer, formalization evidence rescue, Wilson channel alignment, bounded-`n_k` diagonal limit) | C07-L8: next-wave targets |
| earlier report genuine finite SDPI realization | 378 PASS | Every rational scalar SDPI block realized explicitly on a 3-atom conditional-expectation model; no-go for scalar three-norm improvements; both rational separator towers realized rung-wise in genuine finite SDPI systems: hierarchy `power-law (M1)+(M2)` strictly stronger than `summability sum_j[(beta0_j-1)+kappa_j/(1-kappa_j)]<inf` strictly stronger than `termwise decay kappa_j->0`; convergent tower has product `< exp(129/80)=5.0153339...` and rate `>=0.099694...`; divergent tower has `G_j=1+2/ell^2` and product `>= exp(2H_L)` | **C07-L6:** moves to `PROVED` genuine finite conditional-expectation realization + separator verdict; actual Wilson intermediate laws and `(M4)` remain `OPEN`. C07-L2 sharpness class strengthened; C07-L7 testbeds scope-separated |

**Errata integrated in the final addendum.**

- **X0-E1 is confirmed independently** by earlier report E1 and earlier report: corrected bracket `(0.4166556207,0.4166556210)` (Chief finer bracket `(0.41665562094,0.41665562095)`); still `<1/2`.
- **E2:** earlier report's consumer hypothesis `alpha_j<=u_0-m` is impossible at benchmark (`u_0=1<m_root`); correct `alpha_j<=u_0=1+a` (`alpha_j<=u-m` with `u=u_0+m`).
- **E3 / Chief C-1:** the 18-node DAG lacked the finite-`p=2` product input from `NMINUS2_CLOSURE`; Chief's `EXACT_PRODUCT_FINITE_P2` node (rank 3) is the explicit acyclic repair (earlier report/133 confirm the equivalent rank-2-to-3 edge).
- **E4:** `K_1=0,beta=1` check label: finite `m` rate is `2/[3(1+m)]<2/3`, only the supremum `2/3` as `m->0+`.
- **E5:** `Phi_k^{(2)*}` is the exact best rate only at `varpi0=1/2` (or capped objective); at `varpi0=1`, `p=2,k=1,K_1=1,n_0=2,a=0`, `m=1/2,u=3/2` gives rate `1/3>3/10`.
- **E6:** `m_*^{imp}` belongs to repaired Theorem A'/B2 plus Def. 44/regularity, not literal Cor. 102.
- **E7:** boundary statement `m_b=1-a` requires `0<=a<1`.
- **E8 (`COUNTEREXAMPLE`):** early levels with `n^p<=K_1` cannot be absorbed from `(M1)-(M3)` alone: scalar blocks `(1,1,9/10)` and `(1,1,100/101)` satisfy vacuous `kappa<=2` but have `C_B^{min}(u=2)=19,201`. Correct fix: assume `n_0^p>K_1` or shift `(H1)`/early-level bound `K_1/n^p<1`.
- **X2-E1 (earlier report):** 15 of 16 printed conditional-gap upper endpoints in earlier report are 9-digit floors; exact values and all optimizer/rate conclusions unaffected; 1-ulp-ceiling endpoints in earlier report Sec. 3.3.
- **earlier report:** earlier report Theorem 3(5) proof dropped a `(1-a)` factor; repaired strict-dominance proof certified on the `a` grid.
- **earlier report overclaim register E-1..E-8:** capped objective invalid outside `varpi0=1/2`; sharp-closure table row parameter mismatch (`K_1=1/2` vs `K_1=1` at `a=1/2`); `p=2` first-order exchange `2K_0/n_0+8K_1/(3n_0^2)`; literal-vs-repaired attribution; no `E`/FVC implication; plus carried inherited errata.

**Final ledger statuses.** L1 `OPEN` at actual Wilson (algebra `PROVED`; `(G0)` failing lemma only); L2 algebra `PROVED` (including genuine finite SDPI sharpness class), Wilson instantiation `OPEN`; L3 algebra/analysis `PROVED` (finite+infinite `p=2` optimizer, `Theta(4^{-k})` laws, thresholds), Wilson `OPEN`; L4 `PROVED-CONDITIONAL` on the corrected 19-node DAG with arbitrary-rate optimizer, audited/replicated; L5 `OPEN` for all-tori `(H1)`/A' (product-Haar diagonal obstruction `PROVED`); L6 `PROVED` genuine finite conditional-expectation realization + separator hierarchy, actual Wilson `M4` `OPEN`; L7 `PROVED` testbeds, scope-separated; L8 consumer cards/DAG/overclaim register delivered, exact Wilson estimates `OPEN`. **No actual 4D SU(2) Wilson `(M1)-(M4)`, all-tori `(H1)`, A' diagonal-limit/regularity/nontriviality, or mass-gap statement is proved or refuted in this campaign.**

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
