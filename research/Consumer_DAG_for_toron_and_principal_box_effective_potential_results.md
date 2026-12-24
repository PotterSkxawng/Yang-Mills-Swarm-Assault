# Integrator card

| Field | Content |
|---|---|
| **Wave / campaign / role** | Wave 39 · Campaign C03 · Bridge/Consumer 1 (B1) |
| **Ledger item moved** | C03-L8 (primary: consumer bridge from toron/effective-potential results to C01/C02 spectral decisions and the mass gap), with C03-L4/L5/L7 scope interfaces. Deliverable: an accepted-results consumer DAG to Wall-I, Wall-II and the constructive-existence branches, with exact constants and every missing hypothesis named. |
| **Exact claims / labels** | (1) `PROVED` (pure-stdlib exact recomputation): K=210 (a=1) `B_lb/delta_ub=680.315562`, `ln=6.522557>6.5225`; failure at `beta>=883/10000` (ratio `1.002394>1`); failure at `beta>=51/200=0.255` for `Omega<=3.375` (ratio `29.372853`, product `1.005084>1`); gap violation at `beta=1` (`lambda_1+Omega_ub=8.1798709<9.0108523`, margin `0.8309814`), allowance `a_*-lambda_1=4.2058854>4.2058`, gap threshold `beta>=31/50` (margin `0.0006831`); K=84 and K=238 seed constants reproduced/cross-checked. (2) `PROVED` (consumer graph certificate): 54-node/38-edge acyclic consumer DAG, 13 root hypotheses, 10 conditional edges, 9 blocked no-edge pairs, non-circular; **no path** from any C03 result node to any Wall-I/Wall-II/existence/mass-gap target; conditional derived nodes are not proof-reachable from results. (3) `PROVED-CONDITIONAL`: box-level `(B°)` failure at `beta_eff>=51/200`, `(B_tun)` witness exclusion `beta_eff<51/200` i.e. `s>0.503392 e^{C(h)}`, and gap transfer at `beta_eff>=31/50`, conditional on named `(P)`, `(P_hol)`, `Omega<=3.375`, compact-quotient transfer. (4) `PROVED` no-edge / non-implication verdicts: C03 supplies **zero** edges/constants to Wall-II `(H2)_diag/BP_loc/SDPI`, constructive-existence UV/OPE/Ward roots, or any continuum mass gap; `1027/1028` is a constrained restricted-flat pure-link boundary only; a lower-bound Ritz ratio `<1` is not a non-failure proof. |
| **Scope** | All certified Ritz inequalities and thresholds concern the reduced flat-chart constant-mode Hamiltonian `H_cl(beta)` plus bounded SO(3)-invariant `U`. Compact-quotient analytic transfer is `PROOF SKETCH WITH GAPS`; actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, `(H2)`, mass gap and Clay remain `OPEN`. |
| **Constants** | `c=1/8192`; `delta=exp(c)-1 in (122077/10^9,122078/10^9)`; `a_*=log(1/delta)=9.010852311502157`; `c_1=11/(3 pi^2)=0.3715110067`; `Omega_1l=2.066494150941`; `Omega_nz=sqrt(3)pi-Omega_1l=3.374903941761`; `sqrt(3)pi=5.441398092703`; `Omega_allow(210,1)>6.5225` and accepted K=238 `Omega_allow(238,1)>6.529167423`; `Phi(1/8192)=2.30149097e-4<2/137=0.014598540146`; pinning `(32/63)^8/64=6.92301793876e-5<c`. |
| **Artifacts** | `REPORT.md` (this note); `checks.py` -> `checks.log` (45 PASS / 0 FAIL, pure Python 3 stdlib, reads two seed certificate tables read-only); `consumer_dag.json`; `CLAIM.md`; `explore.py`. |
| **One-line public summary** | A non-circular consumer DAG and exact rational recomputation mapping toron/constant-mode results to Wall-I, Wall-II and constructive-existence consumers, naming every missing hypothesis and proving which implication arrows do not exist. |
| **Opening exploited** | Prior-wave K=84 Ritz/min-max/scaling/extension/lift results; K=210 exact rational level table (a=1); K=238 exact clusters (a=6/5); prior-wave consumer bridges and abstract independence countermodels; exact constrained `1027/1028` phase boundary; accepted Wave-39 Chief K=238 exact certificate (`Omega_allow>6.529167`) and accepted regularity/lift/heat-kernel theorem. Sibling reports landing during this slot (two-sided K=238 threshold, X3 boundary counterexamples, B2 scope table) are recorded as pending Chief folding and are not premises of any certificate here. |
| **Opening -> result -> ledger** | Seed certificates + accepted Chief certificate -> independent exact recomputation, 54-node consumer DAG and conditional/no-edge theorem package -> C03-L8 answered at the consumer-DAG level; actual-Wilson targets unchanged `OPEN`. |

---

## 0. Verdict at a glance

1. **Consumer DAG delivered (`PROVED` graph audit).** `consumer_dag.json` has 54 nodes, 38 labelled edges, 13 root hypotheses, 10 conditional edges each naming at least one `OPEN` hypothesis, and 9 blocked no-edge pairs. Kahn sort covers all 54 nodes (acyclic); every hypothesis is a root; no target reaches a hypothesis (non-circular). Reachability from all C03 result nodes meets **no** Wall-I, Wall-II, existence or mass-gap target. Conditional consumer nodes are reachable only through conditional edges, never by proof edges alone.
2. **Exact rational recomputation (`PROVED`, reduced model).** From the published K=210 exact level table we reproduce `B_lb/delta_ub=680.315562` at `beta=1` (`X=10001/10000`), `ln>6.5225` (`6.522557`), `1.002394>1` at `beta=883/10000`, and a sharper `Omega_nz` witness: at `beta=51/200=0.255`, `X=1577/1000`, `B_lb/delta_ub=29.372853`, and `exp(-3.375)*B_lb/delta_ub=1.005084>1`. Thus the K=210 (a=1) table alone certifies local-chart failure for every `beta>=51/200` whenever `Omega<=3.375` (covering `Omega_nz=3.3749039418`). This sharpens the prior `67/250=0.268` bridge threshold and agrees with the B2 sibling report's `51/200` constant.
3. **Gap form (`PROVED`, reduced model).** With `lambda_1<4.8049669` (K=210) and `Omega<=3.375`: at `beta=1`, `lambda_1+Omega=8.1798709<9.0108523=a_*`, margin `0.8309814`; gap allowance `a_*-lambda_1>4.2058` (actual lower bound `4.2058854`), improving the K=84 value `4.1771`. At `beta>=31/50=0.62`, exact rational `X=733/625` gives `X*lambda_1+3.374904<a_*` with margin `0.0006831`.
4. **K=84 and K=238 cross-checks (`PROVED`).** From the K=84 table: `beta=1` ratio `574.55491` with `X=1.0001` (prior `574.883` uses `X=1`); at `beta=23/250` and `93/1000` our accurate fixed-point exponential lower bound gives `1.03525` and `1.07709` (both strictly above the prior `1.03229`/`1.07504`), and at `beta=67/250` with `Omega<=3.374904` the product is `1.006383>1`. The accepted Chief K=238 certificate gives `B_238_lb/delta_ub=684.827802` and `Omega_allow(238,1)>6.529167423`; its a=6/5 halfline starts at `0.088391194`, which is **weaker** than the a=1 K=210 halfline `0.0883` (do not mix trial shapes).
5. **Wall-I / Wall-II / constructive existence / mass gap (`PROVED-CONDITIONAL` or blocked).** Under `(P)+(P_hol)+(SCAL)` plus compact transfer and `Omega_eff<=Omega_nz`, any `(B_tun)` witness must satisfy `beta_eff<51/200=0.255`, i.e. `s>exp(C(h)-0.255/c_1)=0.503392 e^{C(h)}`; for `Omega=0` the K=210 a=1 threshold is `beta_eff<883/10000=0.0883`. Smith `E` receives only the inherited positive route from an actual pinned `(B°)` pass via `MAC`: `D(2T_0)<=Phi(1/8192)=2.30149097e-4<2/137`; along tuning requires `M2`, admissibility and ratio `t_1/t_0>=14.32547591`. Wall-II, UV/OPE constructive-existence branches and the mass gap receive **no C03 edge and no C03 constant**.
6. **Scope/errata guard (`PROVED`).** The seed ratio `0.989567<1` at `beta=11/125` is a weak lower-bound certificate, **not** a proof that `B_238(beta)<delta` or that the true model passes; certified Ritz non-failure requires eigenvalue lower bounds / trace upper bounds (a sibling two-sided report now supplies a narrow `[0.08815,0.08820]` Ritz-criterion bracket at a=21/20, pending Chief folding; it still is not a true-trace non-failure proof). Landed X3 counterexamples sharpen C03-L5: the noncommuting adjoint determinant has a conical `2|Z|` term not removable by `cW`; the transverse zero-point potential `E_harm=2|alpha|` is lift-dependent with Weyl-alcove oscillation `2 sqrt(3) pi>10.8828`, exceeding both the K=210/238 allowances and the zero-flux critical threshold; `cW` transforms by an exact `(beta',lambda)` rescaling; and SO(3) invariants require the odd `det(V)` sector. These are reduced-model/testbed results, not Wilson theorems.

---

## 1. Opening exploited -> result -> ledger change

**Opening (seeds and accepted Wave-39 results).** Prior-wave C01 results supplied the flat-chart constant-mode Hamiltonian, exact dilation scaling, K=84 rational certificates, added-potential min-max theorem, extension uniqueness counterexample, lift obstruction, and chart-gluing facts. Prior-wave K=210 (a=1) and K=238 (a=6/5) exact rational level/cluster certificates supplied the strongest seed thresholds. Prior consumer bridges supplied the `(P)`, `(P_hol)`, `(R_hol)`, `MAC`, escape-window method and two abstract positive-spectrum countermodels. The exact constrained `1027/1028` boundary came from the prior restricted-flat analysis. In this wave the Chief independently certified K=238 (`B_238_lb/delta_ub=684.827802`, `Omega_allow>6.529167423`, a=6/5 halfline `0.088391194`) and accepted the regularity/lift/heat-kernel theorem (no C1 extension, lift-fiber unboundedness, heat coefficient `a_2=-(16/3)W(A)`, k=0 determinant ratio 325, odd/even invariant structure). Sibling reports landing during this slot supply a two-sided K=238 threshold at a=1/a=21/20 (`beta>=441/5000=0.0882`; Ritz non-failure `beta<=0.08815`; `Omega_allow>6.543111`), X3 boundary counterexamples (conical term, `E_harm` erratum, `cW` rescaling, odd sector), and a B2 consumer/scope table with the same `51/200` threshold. They are recorded as pending Chief folding in the DAG pending list and are not premises of any inequality certified here.

**Result (this slot).**
1. A machine-checkable consumer DAG separating proof edges, conditional edges with named missing hypotheses, and blocked no-edge certificates.
2. Independent exact recomputation of the consumer constants from the published exact Ritz tables, including the sharper `beta>=51/200`, `Omega<=3.375` trace certificate and `beta>=31/50` gap certificate.
3. Consumer-ready theorem statements for Wall-I `(B°)`, `(B_tun)`, Smith `E`, Wall-II, constructive existence and the mass gap, with an explicit missing-hypothesis table.
4. Sharp non-implication and overclaim verdicts.

**Ledger change.** C03-L8 moves from seeded `OPEN` to **answered at the consumer-DAG level**: every accepted C03 result is mapped to its downstream consumer with exact constants and labelled edge; actual 4D SU(2) Wilson targets remain `OPEN` (no accepted C03 result reaches them). This complements, without duplicating, the B2 sibling's exact constant re-certification and scope table.

---

## 2. Exact constant audit

All inequalities below were checked in exact rational arithmetic (`checks.py`, 45 PASS / 0 FAIL). `Q=10^50` fixed-point alternating Taylor lower bounds for `exp(-y)` after binary scaling, exact rational cube-root ceilings, exact rational `delta`/`a_*` brackets, and exact `Fraction` comparisons; floating point is display only.

| Quantity | Seed / prior bridge | This slot (`checks.log`) | Scope |
|---|---:|---:|---|
| `B_210_lb/delta_ub`, `beta=1`, `X=10001/10000` | `680.315562` | `680.315562`; `ln>6.5225` (`6.522557`) | reduced model, a=1 |
| `B_210` `beta=883/10000`, `X=22457/10000` | `1.002394` | `1.002394>1` | reduced local chart, `Omega=0` |
| `B_210` `beta=11/125` | `0.989567` | `0.989567<1` **inconclusive lower bound** | not a non-failure proof |
| `B_210` `beta=51/200=0.255`, `X=1577/1000` | not in prior bridge | `29.372853`; `exp(-3.375)*ratio=1.005084>1` | reduced local chart, `Omega<=3.375` |
| K=210 gap at `beta=1` | `4.1771` allowance (K=84) | `lambda_1+3.375=8.1798709<a_*`, margin `0.8309814`; allowance `a_*-lambda_1=4.2058854` | reduced model |
| K=238 accepted Chief certificate | `684.827802`, `Omega>6.528` | `Omega_allow(238,1)>6.529167423`; a=6/5 halfline `0.088391194` | reduced model, a=6/5 |
| K=238 two-sided sibling report (pending folding) | none | failure `beta>=0.0882` (a=21/20); Ritz non-failure `beta<=0.08815`; `Omega_allow>6.543111` | reduced model, a=21/20 |
| Escape cutoffs `Omega<=Omega_nz` | `beta_eff<0.268`, `s>0.4861 e^{C(h)}` (K=84) | `beta_eff<51/200=0.255`, `s>0.503392 e^{C(h)}` | conditional `(P)+(P_hol)+(SCAL)` |
| Escape cutoff `Omega=0` | `beta_eff<0.092`, `s>0.7806 e^{C(h)}` (K=84) | `beta_eff<883/10000=0.0883`, `s>0.788457 e^{C(h)}` | conditional; seed K=210 |
| `Phi(1/8192)`, box ratio | `2.30149097e-4`, `14.32547591`/`18.61909135` | inherited; `Phi<2/137` and pinning `(32/63)^8/64<c` rechecked exact | Wall-I positive algebra |

The K=84 recomputation gives `beta=1` ratio `574.55491` at `X=10001/10000` (the seed `574.883` uses `X=1`), and at `23/250` and `93/1000` gives `1.03525` and `1.07709`, which are valid and slightly sharper than the seed's `1.03229`/`1.07504` because binary-scaled Taylor avoids cancellation at large exponents. At `67/250` with `Omega<=3.374904`, product `1.006383>1`, confirming the prior K=84 escape threshold.

The exact constrained `1027/1028` check gives `e^{2/2055}-1<1/1027` (gap `7.689e-11`), `>1/1028` (gap `9.471e-07`), `D(1027)-2/137=+1.152295e-9`, `2/137-D(1028)=+1.419286e-5`. This is `PROVED` in the abelian restricted-flat constrained pure-link class only.

---

## 3. Consumer DAG

`consumer_dag.json` is the machine-readable graph; `checks.py` Section E audits it.

**Semantics.** Nodes carry a kind (`result`, `hypothesis`, `derived`, `theorem`, `wall1`, `wall2`, `existence`, `target`, `note`) and one of the allowed labels (`PROVED`, `PROVED-CONDITIONAL`, `PROOF SKETCH WITH GAPS`, `NUMERICAL`, `COUNTEREXAMPLE`, `OPEN`). An edge is either:
- `proof`: an implication valid within the displayed model/assumptions or the abstract positive-spectrum class, with no additional OPEN hypothesis;
- `conditional`: carries a nonempty `requires` list of root hypotheses, at least one `OPEN`.

`blocked_no_edges` lists explicit implication pairs that are neither edges nor reachable paths; `pending_w39_nodes` lists Wave-39 lanes not folded in the Chief ledger verdict card at write time and not referenced by any graph edge.

**Graph certificate results (all PASS):**
- 54 nodes; 38 edges; 13 hypotheses, all roots; 10 conditional edges all naming at least one `OPEN` hypothesis; 9 blocked pairs with neither direct edge nor path.
- Kahn topological sort covers 54/54 nodes (acyclic); no target reaches a hypothesis (non-circular).
- Seeds = all 17 result nodes. Reachable from seeds: model results, conditional `BOX_FAIL_*`, `BTUN_WITNESS_BOUND`, `GAP_FAIL_AT_BOX`, `LIFT_REQUIREMENT_*`. Intersection with Wall-I/Wall-II/existence/target nodes is empty.
- Conditional derived nodes are excluded from proof-only reachability from seeds.
- Positive consumer paths exist only from the `OPEN` hypothesis `PRINCIPAL_BO`: `PRINCIPAL_BO -> ACTUAL_BTUN` (pinned witness) and `PRINCIPAL_BO -> SMITH_E_DEFECT` (`MAC_PROP`), plus `ACTUAL_BTUN -> MAC_ALONG -> SMITH_E_DEFECT` conditional on `H_MAC_M2`, and `SMITH_E_DEFECT -> ACTUAL_GAP` conditional on `H_BALABAN`.

**Node groups.**
- Accepted/rechecked C03 results: K=84, K=210, K=238 (seed + accepted Chief certificate), scaling, local-chart failure `Omega=0`, local-chart failure `Omega<=Omega_nz`, `Omega_nz`, row extension, added-potential budget, gap violation, noncommuting lift obstruction, accepted regularity/lift heat-kernel theorem, chart gluing, compact-transfer sketch, exact `1027/1028` boundary, and the inconclusive lower-bound note.
- Hypotheses: `H_P`, `H_PHOL`, `H_OMEGA_BOUND`, `H_COMPACT_TRANSFER`, `H_UNIFORM_LARGEBOX`, `H_SECTOR`, `H_MAC_M2`, `H_WALL2_FB`, `H_WALL2_RB`, `H_WALL2_CORE`, `H_BALABAN`, `H_CONSTRUCTIVE_ROOTS`, `H_NONFAIL_UPPER`.
- Conditional derivations: `BOX_FAIL_OMEGA0_COND`, `BOX_FAIL_OMEGANZ_COND`, `BTUN_WITNESS_BOUND`, `GAP_FAIL_AT_BOX`, `LIFT_REQUIREMENT_MODEL` (`PROVED` model), `LIFT_REQUIREMENT_ACTUAL` (`PROVED-CONDITIONAL`).
- Targets: `PRINCIPAL_BO`, `ACTUAL_BTUN`, `SMITH_E_DEFECT`, `ACTUAL_GAP`, five `WALL2_*` nodes, five `EXIST_*` nodes, all `OPEN` or `PROVED-CONDITIONAL` on open roots, none reachable from C03 results.

---

## 4. Consumer theorem statements and missing hypotheses

**Theorem B1-1 (reduced-model constants; `PROVED`).** In the flat-chart constant-mode model with bounded SO(3)-invariant `U`, `theta(H_cl+U)>=e^{-Omega}B_K(beta)`. At `beta=1`: `B_210_lb/delta_ub=680.315562` and `B_238_lb/delta_ub=684.827802`, so any `Omega<6.5225` (K=210) or `<6.529167` (K=238) cannot lift `(B°)`; this covers `Omega_1l=2.066494`, `Omega_nz=3.374904` and `sqrt(3)pi=5.441398`. At `beta>=51/200`, `Omega<=3.375` gives failure (K=210 a=1, ratio product `1.005084>1`). At `beta=1` with `Omega<=3.375`, `lambda_1+Omega<a_*` and the necessary gap fails; at `beta>=31/50` the same holds with margin `0.0006831`.

**Theorem B1-2 (Wall-I conditional bridge; `PROVED-CONDITIONAL`).** Assume `(P)`, `(P_hol)` with bounded SO(3)-invariant `U`, `Omega_eff<=Omega_nz` in dimensionless units, exact principal scaling `beta_eff(s)=c_1(C(h)-log s)`, and compact-quotient transfer `H_COMPACT_TRANSFER` on the failed region.
- Every box with `beta_eff>=51/200=0.255` fails `(B°)`; every `(B_tun)` witness must satisfy `beta_eff<51/200` and `s>exp(C(h)-0.255/c_1)=0.503392 e^{C(h)}`.
- For `Omega=0`, every witness must satisfy `beta_eff<883/10000` and `s>0.788457 e^{C(h)}`.
- At a pinned box `beta_eff>=31/50`, `s(E_1-E_0)<a_*`, so the necessary gap fails; at `beta_eff=1` the margin is `>0.83`.
The alternative `(R_hol)` branch (`Omega_crit(0.21)=9.509613594`, `s_C=0.568212869 e^{C(h)}`, prior free-trace holonomy bridge) is a separate hypothesis branch and must not be mixed with `(P_hol)`.

**Theorem B1-3 (positive Smith `E` route unchanged; `PROVED` algebra / `PROVED-CONDITIONAL` along tuning).** `(B°)` at a pinned box `T_0` implies `D(2T_0)<=Phi(1/8192)=2.30149097e-4<2/137` for every positive symmetric torus system (`MAC_PROP`). Along tuning, `(B_tun)` plus `t_1/t_0>=14.32547591` (or `>=18.61909135`), trajectory match `M2`, admissible boxes and `(B°)` for large boxes imply the pinned Smith defect. C03 supplies only witness exclusion, never a positive `(B_tun)`/`E` proof.

**Theorem B1-4 (no positive C03 edge; `PROVED` graph certificate over the stated DAG).**
- Wall-II: `(H2)_diag`, `BP_loc`, `SDPI`, `FB`, `RB`, Wall-II gap receive zero C03 edges and zero C03 constants. C03's fixed-box spectral model and Wall-II's uniform block-spin/coherence limits are logically independent; the constrained `1027/1028` pure-link separator is not an actual Wilson `(H2)` statement.
- Constructive existence: `O4c/c_2/CFN/L10` (Balaban/UV branch) and `I1/I2/CONT/OPE/FT/Ward/OS Hilbert` (OPE/UV branch) receive zero C03 edges; they remain rooted in independent `OPEN`/conditional inputs.
- Mass gap: no lower bound, thermodynamic limit or continuum gap theorem follows from C03; the reduced-model gap result is an upper bound used only to contradict a necessary `(B°)` condition. Actual mass gap `OPEN`.
- Non-implication: reduced-model failure on `beta_eff>=cutoff` alone decides neither `(B_tun)` nor Smith `E` (abstract positive-spectrum Models E/F, prior bridge); a lower-bound Ritz ratio `<1` is not an upper bound; and a finite-box/spin-model/restricted-flat result is not an actual 4D SU(2) Wilson theorem.

**Missing hypotheses (all named in the DAG; actual-Wilson status in parentheses).**

| ID | Missing hypothesis | Why load-bearing | Status for actual Wilson |
|---|---|---|---|
| `H_P` | principal spectral convergence `(P)` | converts finite-`N` transfer spectra to renormalized limits; needed for witness argument | `OPEN` |
| `H_PHOL` | principal holonomy reduction `(P_hol)` with bounded SO(3)-invariant `U` | identifies actual constant-holonomy transfer with `H_cl+U`; packages holonomy reduction | `OPEN` |
| `H_OMEGA_BOUND` | actual oscillation `Omega<=Omega_nz` (or explicit bound) | selects the `51/200` / `31/50` thresholds and excludes a larger lift | `OPEN`; actual noncommuting determinant not identified |
| `H_COMPACT_TRANSFER` | compact-quotient analytic transfer/cutoff control | turns flat-chart trial-space bounds into compact quotient bounds; `PROOF SKETCH WITH GAPS` below `beta=0.21`, inherited cutoff budget sketch above | `PROOF SKETCH WITH GAPS` |
| `H_UNIFORM_LARGEBOX` | uniform large-box/strong-coupling lower bound in escape window | only route from witness exclusion to an actual `(B_tun)`/`E` decision | `OPEN` |
| `H_SECTOR` | centre-sector-resolved `Z_2^3` Ritz/projection | required for any flux/twist transfer; all-sector Ritz bound not a sector budget | `OPEN` |
| `H_MAC_M2` | trajectory match `M2` / admissible boxes | needed for `MAC_ALONG` route to Smith defect | `OPEN` |
| `H_WALL2_FB`, `H_WALL2_RB`, `H_WALL2_CORE` | Wall-II finite-box bridge `FB`, cube/aspect bridge `RB`, `(H2)_diag/BP_loc/SDPI` | only possible Wall-II→spectral links; none supplied by C03 | `OPEN` |
| `H_BALABAN` | quoted Balaban/Smith structural inputs | conditional Smith gap chain | not proved for actual Wilson |
| `H_CONSTRUCTIVE_ROOTS` | `I1,I2,CONT,SI+` and OPE/Ward/UV roots | independent constructive-existence branches | `OPEN` |
| `H_NONFAIL_UPPER` | eigenvalue lower bounds / trace upper bound | certifies non-failure below the failure threshold; lower-bound ratio `<1` is toothless | `OPEN` (a sibling two-sided Ritz bracket is narrower still, for Ritz criterion only) |

**Landing sibling reports recorded (not premises).** A two-sided K=238 report reports `beta>=441/5000=0.0882` failure at a=21/20, Ritz-criterion non-failure `beta<=0.08815`, and `Omega_allow>6.543111`. An X3 report gives: exact `k=0` kernel/conical `2|Z|` obstruction to a smooth noncommuting adjoint determinant; erratum that the transverse zero-point `E_harm=2|alpha|` is lift-dependent and has Weyl-alcove oscillation `2 sqrt(3) pi=10.8828...` (not `sqrt(3) pi`), exceeding `Omega_crit^0(1)=9.8372` and the K=210/238 allowances; exact `cW` rescaling `(beta',lambda)=(sqrt(beta(beta+c)),beta'/beta)` with compact oscillation `3 pi^4|c|`; and the odd `det(V)` sector (`dim 1,7,28`). These sharpen C03-L5 and the escape-window caveats but prove no actual Wilson target. A provisional K=420 threshold claim is flagged for arithmetic audit and is not used.

---

## 5. Scope / overclaim guard

| Risk | Correct statement |
|---|---|
| Treating K=238/K=210 Ritz failure as actual Wilson `(B°)`/`(B_tun)` failure | Reduced flat-chart constant-mode model; transfer needs `(P_hol)`, compact transfer, bounded `U` control, and for `(B_tun)` an all-`s`/escape-window argument. Actual targets `OPEN`. |
| Quoting `beta>=0.0883` for K=238 a=6/5 | Shape mixing: a=6/5 K=238 halfline starts at `0.088391194`; the `0.0883`/`1.002394` certificate belongs to a=1 K=210. |
| Treating lower-bound ratio `<1` as non-failure | A Ritz lower bound below `delta` only means that trial-space certificate is inconclusive; it is not an upper bound on `theta_cl`. |
| Treating box failure on `beta_eff>=cutoff` as `not (B_tun)` or `not E` | Abstract positive-spectrum Models E/F have identical reduced-domain failure with opposite `(B_tun)`/defect outcomes; only conditional witness exclusion follows. |
| Claiming any C03 edge to Wall-II `(H2)/BP_loc`, UV/OPE, or mass gap | None exists in the DAG; any such arrow is an overclaim. |
| Quoting the constrained `1027/1028` boundary as a Wilson phase transition | Exact only in abelian restricted-flat constrained pure-link class; no Wilson implication. |
| Quoting `V_nz` doubled-chart oscillation `2 sqrt(3) pi=10.8828` | Correct `Omega_nz=sqrt(3)pi-Omega_1l=3.374904` on the fundamental period-pi Weyl cell; `2 sqrt(3) pi` belongs to the transverse harmonic potential `E_harm=2|alpha|`, which is non-periodic/lift-dependent and is a separate escape-window object (landed X3 report). |
| Treating the oscillation budget as scheme-independent for noncommuting determinants | `cW` counterterm transforms by `(beta',lambda)`; oscillation budget applies to the total renormalized bounded potential; conical term not removable by `cW`. |
| Mixing `(P_hol)` (`0.255`, `0.5034 e^{C(h)}`) with `(R_hol)` (`0.21`, `0.5682 e^{C(h)}`) | Separate hypothesis branches; quote the hypothesis with the constant. |

---

## 6. Reproducibility and files

```sh
python3 checks.py > checks.log    # pure Python 3 stdlib, deterministic, 45 PASS / 0 FAIL
```

`checks.py` reads the published K=210 exact level table and K=84 upper-bound table read-only, plus local `consumer_dag.json`. Sections: (A) exact `delta`, `a_*`, `Omega_nz`/`c_1`, pinning/log2 constants; (B) K=210 exact recomputation including `680.315562`, `1.002394`, inconclusive `0.989567`, `51/200` witness `29.372853`/`1.005084`, gap certificates; (C) K=84 recomputation and escape coefficient; (D) exact `1027/1028` boundary; (E) consumer DAG acyclicity, root/hypothesis, reachability, blocked-pair, pending-node and non-circularity audit.

**Final label ledger.**
- `PROVED`: exact `delta`/`a_*`/`Omega`/pinning constants; K=210 and K=84 recomputed ratios and thresholds; `beta>=51/200` for `Omega<=3.375`; gap bounds/thresholds; `1027/1028` boundary in its constrained class; consumer DAG acyclicity/no-path/non-circularity/blocked-pair certificates; reduced-model added-potential and lift/lift-fiber/heat-kernel results.
- `PROVED-CONDITIONAL`: Theorems B1-2 and B1-3 on named hypotheses; accepted Chief K=238 certificate constants; landed sibling two-sided/X3/scope results where labelled conditional.
- `PROOF SKETCH WITH GAPS`: compact-quotient analytic transfer; full compact periodicized toron Hamiltonian; nonperturbative Ad-invariant determinant.
- `COUNTEREXAMPLE` / `ERRATUM`: extension uniqueness; lift-dependent noncommuting determinant; conical obstruction and `E_harm`/`cW`/odd-sector corrections in the reduced model; `1027/1028` model only; mixed-shape threshold and lower-bound-as-nonfailure overclaims.
- `OPEN`: actual 4D SU(2) Wilson `(B°)`, `(B_tun)`, Smith `E`, `(H2)`/Wall-II, compact transfer, uniform large-box lemma, actual nonperturbative `V_eff`, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
