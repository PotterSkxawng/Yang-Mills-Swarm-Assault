# Integrator card

- **Exact claims / labels:** Proof/Breach 4 cross-thread errata addendum for C24-L4. Nineteen addendum adjudications (A-01..A-19: 15 `CORRECT`, 3 `RECONCILE`, 1 `UNRESOLVED`) extend the existing X1 and Deputy errata registers without restating their entries. Main results: (1) resolved the weighted-coherence conflict: the late `K_W` downgrade is superseded by the independently repaired full-Gram proof `K_W*=2` in the product-Gaussian testbed and `K_W=8 mu_*(1-mu_*)<=2` on the symmetric iid two-half product-law class (`PROVED` in testbed; no actual-Wilson promotion); (2) corrected the moving-CFN step-margin peak from `e^{M-1}` to `e^{M/2-1}` and replaced the resulting underbounding `Phi_M` closed form (`ERRATUM` to report 226; report 239 was correct); (3) corrected the reversed `C_v` conversion direction (`25/16 < 16/9`) and adopted the sharpened `C_v^new` where its hypotheses hold; (4) recorded the accumulated-residual sign erratum, alternating-residual attribution, saturated-model separation, and three boundary errata; (5) corrected the thin-rectangle loop witness to 624/16/0/608 and `39/16 - rho_240/64`, replacing the stale `549/256` still propagated in one report; (6) corrected the single-link small-beta coefficient to `3/(16n')`; (7) flagged three retracted/refuted statements still present in a consumer card pack (`log dim H_N` full-class supremum, `beta_{n'}`/`127/128`, two-block compression equivalence); (8) resolved a prior "claimed only" snapshot caveat by the filed weight-6 computation (`889` actual, `1048` quotient, `1373` ambient); (9) recorded an unresolved governance contradiction: the live ledger cites dossier sections and a public dossier file that do not exist while the dossier file remains the 21-line launch seed.
- **Scope:** all corrections are finite-N, product-law, constrained pure-link, model-class, finite-slice, finite-B4, or abstract normal-form statements. No result closes, promotes, or refutes an actual 4D SU(2) Wilson target; every actual-Wilson target remains `OPEN`.
- **Constants (key):** `K_W*=2`; `L<=2/(n'+3)`, `W<=2n'/(n'+3)<2`; `L=2/(n'+8)` at `n'=10` gives `R_w=10/9>1`; discriminant of `72n^2-200n+143` is `-1184`; step-margin peak `u=e^{M/2-1}`, maximum `(M/2)^M e^{2-M}`, ratio to the erroneous value `(e/2)^M > 1.8e4` at `M=32`; `(e/2)^32>1.8e4`; `Phi_32(1)>10^25`; `C_v^new=1417031/3110400 < 478/675` at the rational test point; `25/16 < 16/9`; alternating residuals `23.7468129` (gap 1/4) and `23.3488729` (gap 1/10); split ratios at `N=16,17,18`: `1.039743, 1.017061, 0.995740`; block-map vs fixed-theta Gaussian sums `<4` vs `<1/2`, averaged `4/h` vs `1/(2h)`; rectangle counts `(624,16,0,608)`, quotient `(624-4*rho_240)/256 = 39/16 - rho_240/64 > 2.37`, old `549/256`; single-link coefficient `3/(16n')` vs stale `3/(4n'^4)` with ratio `n'^3/4`; envelope `16(1+e^{-x})<=32` vs false uniform `17` at `x>=ln16`; 2D Z2 `P(+)=387/514`, `P(-)=127/514`, `E=130/257`; `varpi=0.279017572885...`; `K_1^*(K_W)=sup_{0<W<=K_W} qW`; legal-torus `c0>=(1+1/n')^4>1+1/n'^2`; weight-6 `889/1048/1373` with kernel `484=159+325`.
- **Files:** `REPORT.md`, `ERRATA_ADDENDUM.md`, `errata_addendum.json`, `checks.py`, `checks.log` (67 PASS / 0 FAIL), `register.py`, `CLAIM.md`.
- **One-line public summary:** A cross-thread errata addendum adjudicates conflicting claims from the wave's campaign reports, repairs stale constants, propagation gaps and one unresolved governance contradiction, and leaves every actual 4D SU(2) Wilson target open.
- **Opening exploited:** the existing X1 register and Deputy register, the filed campaign reports and ledgers, and the in-flight synthesis cards. The opening was that several post-snapshot reports repaired or refuted claims that earlier registers had not yet reconciled; a cross-thread addendum could close those conflicts without duplicating the existing registers.
- **Opening -> result -> ledger status change:** existing errata registers + late campaign reports -> 19 addendum adjudications with dual line-locked evidence and exact checks -> C24-L4 moves from register maintenance to cross-thread closure and propagation-gap identification; all actual-Wilson rows remain `OPEN`.

## 1. Method and distinctness

The work is a cross-thread errata addendum, not a restatement of the X1 register (E-01..E-16) or the Deputy register (E-01..E-08). Each addendum item pairs conflicting statements, names the authoritative source, assigns one adjudication, gives corrected consumer wording and scope, and supplies an exact check where arithmetic is involved. The addendum is generated from a machine-readable JSON record and independently verified with a pure-stdlib script.

## 2. Addendum summary

| ID | Finding | Adjudication | Corrected consumer rule |
|---|---|---|---|
| A-01 | Late `K_W` downgrade conflicts with repaired proof | CORRECT / ERRATUM + PROVED repair | Testbed `K_W*=2`; symmetric product-law `K_W=8mu_*(1-mu_*)<=2`; actual Wilson OPEN |
| A-02 | Step-margin peak misstated as `e^{M-1}` | CORRECT / ERRATUM | Peak `e^{M/2-1}`; max `(M/2)^M e^{2-M}`; counterexample survives |
| A-03 | `C_v` conversion direction reversed; "sharpest" premature | CORRECT / ERRATUM | `25/16<16/9`; use `C_v^new` where valid; no optimality claim |
| A-04 | Accumulated-residual sign and absolute-value error | CORRECT / ERRATUM + COUNTEREXAMPLE | `+E_N/A`, Abel-summation `Eps_Abel`, `W_Abel` |
| A-05 | Alternating-residual attribution | CORRECT / ERRATUM | 23.7468 for gap 1/4; 23.3489 belongs to gap 1/10 model |
| A-06 | Boundary Phi/split/coboundary errata | CORRECT / ERRATUM | Exact divergent Phi; split valid for `N>=18`; coboundary necessity only for fixed-coordinate CFN/pointwise case |
| A-07 | Two saturated moving-CFN models conflated | RECONCILE | Block map: minimax 1, averaged `4/h`; fixed-theta Gaussian: `1/8`, `1/(2h)` |
| A-08 | Thin-rectangle loop counts corrected in one report but stale in another | CORRECT / ERRATUM | `(624,16,0,608)`, quotient `39/16 - rho_240/64`, not `549/256` |
| A-09 | Single-link small-beta coefficient | CORRECT / ERRATUM | `3/(16n')`, not `3/(4n'^4)`; ratio `n'^3/4` |
| A-10 | Uniform finite-size envelope coefficient | CORRECT / ERRATUM | Exact `16(1+e^{-x})<=32`; `17` only if `x>=ln16` |
| A-11 | 2D Z2 finite-torus GKS constants | CORRECT / ERRATUM | `P(+)=387/514`, `P(-)=127/514`, `E=130/257` |
| A-12 | `varpi` decimal digits | CORRECT / ERRATUM | `0.279017572885...`; quote `>=0.279017` |
| A-13 | `c_*/q` "iff" quantifier slip | CORRECT / ERRATUM + COUNTEREXAMPLE | `K_1^*(K_W)=sup_{0<W<=K_W} qW`; equivalence needs lower bound on W |
| A-14 | S1 admissibility wording | RECONCILE | Inadmissible only at `c0=1`; admissible on every legal torus |
| A-15 | `(S)`-redundancy tension | RECONCILE | Explicit threshold `n'^2>=a0 K_W(1+a0/m)`; keep `(S)` below it |
| A-16 | Check log contradicts FAIL=0 statement | CORRECT / ERRATUM | Suspend certification; log says PASS=2496 FAIL=3; restrict endpoint claim |
| A-17 | Consumer card pack repeats three retracted/refuted statements | CORRECT / ERRATUM | Restrict supremum to `K=P_NKP_N`; use `Lambda` and `63/64`; use four-block Schur criterion |
| A-18 | Prior "claimed only" weight-6 caveat resolved | CORRECT / status update | Filed computation proves `889` actual, `1048` quotient, `1373` ambient; B4-only caveat |
| A-19 | Ledger cites missing dossier sections/public dossier | UNRESOLVED / OPEN | Do not cite absent dossier sections; live ledger and filed reports are authoritative |

## 3. Cross-thread reconciliations

### 3.1 Weighted coherence (A-01)

One late consumer report declared sharp `K_W=2` unproved and downgraded consumers to `[2,12/5]`; a second card stated sharp `K_W` open on `[2,infinity)`. Four independent reports (081, 083, 090, 092) prove the repaired full-Gram chain: `D/alpha!<=C/4`, `T_0>=N_I+C/2`, incidence `C(n'-1)<=8N_I`, hence `L<=2/(n'+3)` and `W=R_coh L/n'^2 <= 2n'/(n'+3)<2`; the 8-star has `W=2n'/(n'+8)->2`. Therefore `K_W*=2` in the product-Gaussian testbed and `K_W=8mu_*(1-mu_*)<=2` for symmetric iid two-half product laws. The diagonal-only numerator erratum remains valid; `K_W=1` and Lemma L remain refuted. Actual-Wilson weighted coherence stays `OPEN`.

### 3.2 Moving-CFN step margin (A-02)

For `f(u)=u^{-2}(1+ln u)^M`, differentiation gives `f'(u)=u^{-3}(1+ln u)^{M-1}[M-2(1+ln u)]`, so the unique critical point is `u=e^{M/2-1}` and the maximum is `(M/2)^M e^{2-M}`. The erroneous value `M^M e^{-2(M-1)}` at `e^{M-1}` underestimates the true maximum by `(e/2)^M`, which is greater than `1.8e4` at `M=32`. The explicit counterexample and the uniform-margin repair in the original report survive because the corrected maximum at `M=32` is still greater than `10^25`, far above the needed bound; only the closed form and the sufficient threshold change to `U_*>=e^{M/2-1}`.

### 3.3 Other exact reconciliations (A-03..A-16)

- `C_v`: `u<=4v/3` implies `u^{-2}>=(9/16)v^{-2}`, not the reversed bound; from `v<=5u/4` one gets `u^{-2}<=(25/16)v^{-2}`, and `25/16<16/9`, so the old constant is valid but not shown sharp. The revised constant is strictly smaller at the rational test point.
- Accumulated residual: the printed `-E_N/A` sign is refuted by the admissible tuple with corrected value `+124.860360...` versus the printed upper bound `-90.82567...`; the Abel-summation repair gives `Eps_Abel` and `W_Abel`.
- The alternating-model residual 23.35 belongs to the `eta=1/10` model; the `3/10,4/5` model has gap 1/4 and residual 23.7468.
- The two saturated models remain distinct; the split ratio first becomes valid at `N=18`; the thin-rectangle witness has corrected counts 624/16/0/608 and quotient `(624-4rho_240)/256`; the single-link coefficient is `3/(16n')`; the finite-size envelope coefficient is `32` uniformly, with `17` only above `x>=ln16`.
- The 2D Z2 old pair fails normalization; corrected probabilities sum to 1. The `varpi` stale digits differ from the certified value by more than `2.5e-8`. The `c_*/q` counterexample has `W=kappa=1/n'^2`, `q=n'^2`, while the uniform constants hold with `K=1`. Legal torus `c0` exceeds `1+1/n'^2`. The `(S)`-redundancy tension is reconciled by the explicit threshold.

### 3.4 Propagation and governance (A-17..A-19)

- One consumer card pack still asserts the retracted all-`K` supremum `log dim H_N`, the refuted `beta_{n'}` norm with `127/128`, and the refuted two-block full-space equivalence. The corrected statements are: restrict the supremum to support-restricted blocks `K=P_NKP_N`; use `Lambda(g)=max_rho |c_rho|/d_rho` with rate `1-m^2 Lambda^2 rho_K`, legal `63/64` at `m=1/4`, boundary `15/16`; use the four-block Schur criterion with the necessary floor `C_A>=1/lambda_min^perp` and `lambda_min^perp<=1`. This confirms the live red flag on the card pack.
- A previously "claimed only" weight-6 multiplicity is resolved by the filed computation: actual B4 multiplicity `889` (dim 500), bosonic quotient `1048` (dim 590), ambient `1373` (dim 780), with kernel `484=159+325`. The caveat is B4-equivariant only; continuous O(4) refinement is not computed and actual-Wilson OPE/Ward inputs stay `OPEN`.
- The live campaign ledger cites dossier sections and a public dossier file that do not exist; the dossier file remains the 21-line launch seed. Until the Chief writes it, the live ledger verdict card and filed reports are the authority.
- The check-log contradiction in report 080 is unresolved by its own report: the log records `SUMMARY PASS=2496 FAIL=3` while the text promises `FAIL=0`. Certification is suspended pending a corrected log/report and rank-one-neutral endpoint restriction.

## 4. Exact checks and reproducibility

`python3 -I -S -B checks.py > checks.log` runs 67 pure-stdlib checks: source-line locks, exact rational arithmetic, high-precision Decimal evaluations, register schema/integrity, and source-existence/line-range checks. Result: `SUMMARY PASS=67 FAIL=0 TOTAL=67` and `ALL ADDENDUM CHECKS PASSED`. All checks are deterministic and read only local source/report files.

## 5. Scope and actual-Wilson status

No addendum item proves, refutes, or promotes an actual 4D SU(2) Wilson target. The repaired `K_W*=2`, corrected transient constants, rectangle witness, single-link coefficient, GKS probabilities, `varpi`, and weight-6 multiplicity are testbed, finite-N, finite-group, constrained-model, or finite-representation statements. All actual 4D SU(2) Wilson targets remain `OPEN`, and no toy/finite/conditional/adjacent-dimension result is exported as an actual-Wilson theorem.

## 6. Credits and files

Internal lineage only: the existing X1 and Deputy errata registers, and the filed wave reports named by the addendum's source pins. No external material copied; no network or third-party packages. Supporting files: `ERRATA_ADDENDUM.md` (line-locked register), `errata_addendum.json` (machine-readable), `register.py` (generator), `checks.py` and `checks.log` (reproducible verification), `CLAIM.md`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
