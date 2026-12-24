# earlier report - Red-team audit of C08-L4 and C08-L1: full-space vs gauge-invariant H2, the four-block correction, `lambda_min_perp`, and actual-Wilson scope

## Integrator card

- **Slot / role:** earlier report, Adversarial/Red-Team 1 (X1), Campaign C08.
- **Ledger items moved:** C08-L4 (primary: gauge compression physical kernels, full vs invariant H2, universal `lambda_min_perp` bounds); C08-L1 (secondary: actual-Wilson `(H2)_diag` and `(H2)` on gauge-invariant/full space at `beta_W > 0`).
- **Exact claims and labels:**
  1. **REFUTED as general theorems (`COUNTEREXAMPLE`):** earlier report Theorem 1 / C15 dossier C15-2, earlier report Thm 1, earlier report Thm A, earlier report §1, earlier report Thm A/B1-1 and earlier report Thm C15-C claim `Range(U) ⊂ A'`, hence `Q=0, P=I, T_c=0` on all of `A'^perp`, `S_full ⇔ S_gi ∧ C_A ≥ 1/lambda_min^perp`, `C_B^{min,full}(C_A)=C_B^{min,gi}(C_A)` for `C_A ≥ 1/lambda_min^perp`. Exact 1D Z2 `4->2` counterexample: `W := U((A'^c)^perp)` is 2-dimensional, `Q=I, P=0, T_c != 0` on `W`; `W` imposes a genuine `C_B` floor `2/3` (Haar) and `6/7` (holonomy weights `(3,1)`). Correct theorem is **four-block**: `A' = U A'^c ⊕ H_perp`, `A'^perp = W ⊕ K_g`, with a coupled `W-K_g` Schur inequality.
  2. **SURVIVES (`PROVED`, finite algebra):** the `A'` compression of Def. 99 H2; the universal bound `lambda_min^perp := inf sigma(L'|_{A'^perp}) <= 1` from the single-link trial, hence every full-space H2 pair satisfies `C_A >= 1`; the exact 2x2->1x1 Z2 toy tables (coarse gauge group trivial so `W=0`).
  3. **ERRATUM (exact rational certificate):** earlier report's displayed "full-space" values `C_B^{min,full}(C_A=2) = 1.1369691630` (`m=1/2`) and `C_B(2) = 13.0531208474` (`m=4/5`) are not full-space values: at both couplings `2 < 1/lambda_min^perp` (`2.0176724547`, `13.0067273848`), so full-space H2 is infeasible for every `C_B`; the numbers are gauge-invariant `C_B^{min,gi}(2)` (computed in the seed script from the trivial-sector matrices only). Independent rational complement witnesses with Rayleigh quotients `64424037760967/129986606403052 = 0.495620583872 < 1/2` (`m=1/2`) and `3317839406414181/43139383619133530 = 0.076909754569 < 1/2` (`m=4/5`) certify negative full-space defect at `C_A=2`.
  4. **ERRATUM (positive-beta coefficient):** earlier report and earlier report display the single-link Rayleigh quotient as `1 - 3 beta^2/(4 n'^4) + O(beta^3)`. Exact Weingarten (`int tr(U)tr(UA)dU = 1/2 tr A`), action `exp((beta/2) chi_{1/2})`, gives `beta^2/16` per crossing plaquette, and a fixed link lies in `n'^4` cubes with `3 n'^3` single-link crossing incidences, so the sharp identity is `rho(beta) = 1 - 3 beta^2/(16 n') + O(beta^3)`. earlier report's displayed `3 beta^2/4` has a factor-4 Weingarten error and drops the other cubes; earlier report repeats the wrong equality. The separation conclusion `C_A^{min,gi} < 1 < 1/lambda_min^perp <= C_A^{min,full}` at fixed finite torus and small `beta > 0` survives via the `K_g` single-link lemma, with the stronger lower bound `C_A^{min,full} >= 1 + 3 beta^2/(16 n') + O(beta^3)`.
  5. **C08-L1 verdict (`OPEN`):** actual 4D SU(2) Wilson `(H2)` on `A'`, full-space `(H2)`, `(H2)_diag`, and uniform constants at `beta_W > 0` remain `OPEN`; the positive-`beta` result is fixed-torus, small-`beta`, no uniformity in `(L,n')`, no infinite-volume or mass-gap content. Full-space H2 is strictly stronger than gi H2 at small positive `beta` (pure `K_g` floor); it cannot replace gi H2 in a uniform proof. The earlier report/370/492 separators are constrained pure-link class only, not actual Wilson.
  6. **Minor errata:** earlier report's displayed 1D link-factor weight `prod_e(q + p(-1)^{U_e})` is not gauge invariant; the certified `6/7` is reproduced by the gauge-invariant holonomy-sector weights `(w_0,w_1)=(3,1)`. earlier report §4 d=2 corner value `1/6` should be `1/7` (`2/(2d+m^2)` at `d=2,m^2=10`).
- **Scope:** finite-lattice/exact algebra, exact rational finite-model certificates, and finite-volume small-beta perturbation theory only. No actual 4D SU(2) Wilson proof or counterexample is claimed here.
- **Constants:** `2/3` (1D Haar W-floor), `6/7` (1D holonomy weights `(3,1)` W-floor), `1` (1D GI `C_B` floor), `2.017672454747` / `13.006727384814` (2D toy floors), `0.495620583872` / `0.076909754569` (exact witness quotients), `3 beta^2/(16 n')` vs `3 beta^2/(4 n'^4)`, `n'^4` cubes per link, `3 n'^3` crossing incidences.
- **Files:** `the working archive report/{CLAIM.md,REPORT.md,checks.py,checks.log,witness_2d.json}`; `checks.log`: **44 PASS / 0 FAIL** (exit 0).
- **One-line public summary:** The two-block full-space H2 formula is refuted in general by an exact four-block `W` counterexample; the four-block repair, universal `lambda_min_perp <= 1`, two mislabeled `C_B(2)` seed values, and the sharp `3 beta^2/(16 n')` positive-beta coefficient are certified, while actual-Wilson `(H2)`/`(H2)_diag` stay OPEN.
- **Opening exploited:** earlier report Theorem 1 / C15-2 and the earlier report/249/250/252/499/501 correction chain; earlier report T1/T2; earlier report Thm 2.1-2.2; earlier report/earlier report positive-beta separation.

---

## 1. Objects and exact definitions

Let `mu'` be a gauge-invariant probability law on fine links of a finite torus, `c` the gauge-equivariant straight-path block map with surjective vertex map `rho`, `mu^c = c_* mu'`, `U F = F o c : L^2(mu^c) -> L^2(mu')` (an isometry), `Q = U U^*` (coarse conditional expectation), `P = I-Q`, `L' = n'^{-d} sum_x (I - P'_x)`, `L_c = n^{-d} sum_y (I - P^c_y)`, `T_c = U L_c U^*`, `A' = L^2(mu')^G` (fine gauge-invariant), `A'^c = L^2(mu^c)^{G_c}` (coarse gauge-invariant). H2 on `A'` (Def. 99) is `C_A^{-1} P + C_B^{-1} T_c <= L'` on mean-zero `A'`; the full-space form is the same inequality on all mean-zero `L^2(mu')`.

## 2. C08-L4: the two-block identity is false; exact four-block repair

### 2.1 The false step

earlier report §1 and the six reports listed in the Integrator card assert `U(L^2(mu^c)) ⊂ A'`, hence "`U^*` vanishes on `A'^perp`" and `Q=0, P=I, T_c=0` there. Only coarse **gauge-invariant** functions lift to fine gauge-invariant functions: `U A'^c ⊂ A'` and `U^* A' ⊂ A'^c`. A coarse non-invariant character `F in (A'^c)^perp` lifts to `U F in A'^perp` with `Q(UF)=UF`, `P(UF)=0`, `T_c(UF)=U L_c F != 0` in general.

### 2.2 Exact 1D counterexample (independent certification, checks §A)

On the 1D Z2 ring `M=4 -> L=2`, `n'=2, n=1`, gauge-invariant holonomy-sector weights `mu(U) proportional w_{hol(U)}` with `(w_0,w_1)=(1,1)` (Haar) or `(3,1)`, take `F(V)=(-1)^{V_0}` and `f_0(U)=F(c(U))=(-1)^{U_0+U_1}`. Exact `Fraction` enumeration over all 16 configurations (using the weighted inner product) verifies:

- `Pi f_0 = 0` (`f_0 in A'^perp`), `Q f_0 = f_0`, `P f_0 = 0`, `T_c f_0 != 0`; the same holds for `f_1(U)=(-1)^{U_2+U_3}`; `W=span{f_0,f_1}` has dimension 2.
- Commutation `[L',Pi]=[Q,Pi]=[T_c,Pi]=0`; `L'` preserves `W` in this family; `L'` is weighted-self-adjoint.
- The `W`-block generalized ratio `max_{f in W} <f,T_c f>_mu / <f,L' f>_mu` equals `2/3` (Haar) and `6/7` (weights `(3,1)`), while the gauge-invariant `C_B` floor on `A'^c_0` is `1` in both. Thus `W` contributes a nonzero `C_B` constraint even though it is dominated by the GI floor in this family; the old "no `C_B` cost" statement is false as an operator statement.
- Single-link `s_0(U)=(-1)^{U_0}` has `Pi s_0=0` and Rayleigh quotient exactly `1` (both models), confirming `lambda_min^perp <= 1`.

earlier report's `6/7` is reproduced by the holonomy-sector weights; its displayed product `prod_e(q+p(-1)^{U_e})` is not gauge invariant and is an erratum of wording only.

### 2.3 Corrected four-block criterion

With `H_perp := A' cap ker U^*`, `W := U((A'^c)^perp)`, `K_g := A'^perp cap ker U^*`:
```
L^2(mu') = (U A'^c ⊕ H_perp) ⊕ (W ⊕ K_g),   A' = U A'^c ⊕ H_perp,   A'^perp = W ⊕ K_g.
```
On `W`: `Q=I, P=0, T_c = U L_c U^*` is unitarily equivalent to `L_c|_{(A'^c)^perp}`; on `K_g`: `Q=0, P=I, T_c=0`. `L'` reduces `A' ⊕ A'^perp` but need not preserve `W` or `K_g` separately. Writing `L'|_{A'^perp} = [[A,B],[B^T,C]]` in the `(W,K_g)` splitting, full-space H2 is equivalent to:
1. gauge-invariant H2 on `A'`; and
2. the block inequality `[[A - C_B^{-1} T_W, B],[B^T, C - C_A^{-1} I]] >= 0`, equivalently `C - C_A^{-1} I > 0` and `A - C_B^{-1} T_W - B (C - C_A^{-1} I)^{-1} B^T >= 0`.

In Abelian Walsh/product-Haar diagonal models `B=0` and this decouples into a `K_g` `C_A` floor `C_A >= 1/lambda_min(K_g)` and a `W` `C_B` floor `C_B >= max_{F in (A'^c)^perp} E^c_n(F)/E'_{n'}(F o c)`. This criterion is `PROVED` finite algebra (independently re-derived here; agrees with earlier report/249/499/501).

### 2.4 Why the 2x2->1x1 toy never saw it

For the 2D Z2 `2x2 -> 1x1` toy, the coarse torus has one vertex with self-loop links; every coarse gauge transformation acts trivially on a self-loop, so `G_c={1}`, `A'^c = L^2(mu^c)` and `(A'^c)^perp = 0`, hence `W=0` and `A'^perp = K_g`. Our checks §B verify `c(g.U)=c(U)` for all `16 x 256` pairs. All exact tables of earlier report/243/250/251 on this toy remain valid, but they cannot certify the general two-block formula.

## 3. Universal `lambda_min^perp <= 1`: survival and scope

`PROVED` (audit confirms): for any gauge-invariant `mu'`, any mean-zero single-link function `f(U_e)` satisfies `R' f = 0` (Haar gauge average at one endpoint), so `f in A'^perp`; `(I-P'_x)f=0` for cubes `x` not containing `e`, and there are exactly `n'^d` cubes containing `e` (checked for 4D `n'=2,3,4`: `n'^4=16,81,256`). Each contributes at most `||f||^2`, so `<f,L' f>/||f||^2 <= n'^{-d} n'^d = 1`. Hence `lambda_min^perp <= 1`, and any full-space H2 pair satisfies `C_A >= 1/lambda_min^perp >= 1`. At product Haar equality `lambda_min^perp = 1` holds (single nontrivial link attains `1`; all supports have `|union An(e)| >= n'^d`).

Scope cautions: (i) `lambda_min^perp` is defined on all of `A'^perp = W ⊕ K_g`, so when `L'_{WK} != 0` it mixes the two blocks; earlier report shows `lambda_min^perp <= lambda_min(C - B^T A^{-1} B)` with strict inequality under coupling, so `1/lambda_min^perp` is not the exact pure-fibre `C_A` threshold and cannot serve as the sole full-space floor. (ii) `lambda_min^perp <= 1` is an upper bound; there is **no** uniform lower bound at `beta_W > 0` along tori/towers. In the exact 2D toy, `lambda_min^perp = 1` at `m=0`, `0.495620583830` at `m=1/2` (floor `2.0176724547`), and `0.07688329...` at `m=4/5` (floor `13.0067273848`). (iii) At fixed finite `beta`, positivity is finite-dimensional.

## 4. Erratum: the displayed `C_B^{min,full}(2)` values are gauge-invariant values

earlier report §0(3) prints: "Full frontier at `m=1/2`: `C_A^{min,full}=2.017672454747`; at `C_A=2`, `C_B^{min,full}=1.1369691630 ...`; at `m=4/5`, `C_B(2)=13.0531208474`." But `C_A=2` lies below both floors (`2 < 2.0176724547` and `2 < 13.0067273848`), so by the theorem itself no `C_B` can make full-space H2 hold: `C_B^{min,full}(2) = +infinity` (infeasible). Inspection of the seed script `z2_2x2_full_exact.py` lines 375-385 shows `cb_at_CA` is built only from the trivial-sector matrices `L0, P0, Q0`; these are `C_B^{min,gi}(2)` values.

Independent exact certificates (checks §B): in the 2x2->1x1 toy at `m=1/2` there is a mean-zero-orbit vector `v in A'^perp` with exact weighted Rayleigh quotient
`64424037760967/129986606403052 = 0.495620583872 < 1/2`
(orbit sums exactly zero; full-space defect `Lquad - (1/2)||v||^2 = -1707796321677/14 < 0`); at `m=4/5`, a witness with quotient
`3317839406414181/43139383619133530 = 0.076909754569 < 1/2`
(defect `-54755557209457752/61 < 0`). Since `W=0` in this toy (`P=I`, `T_c=0` on `A'^perp`), each negative defect makes full-space H2 fail for every `C_A <= 2` and every `C_B > 0`, in particular at `C_A=2`. At `m=0` the single-link quotient is exactly `1`, so `C_A=2` is feasible and the printed `1/2` is correct there. Corrected full frontier for the toy: `C_A^{min,full} = max(C_A^{min,gi}, 1/lambda_min^perp)` (`2.0176724547` at `m=1/2`, `13.0067273848` at `m=4/5`), and for `C_A` above the floor `C_B^{min,full}(C_A) = C_B^{min,gi}(C_A)`; below the floor, infeasible. earlier report repeats the general two-block formula (lines 12, 38, 40, 44) and must be corrected to the four-block criterion.

## 5. Positive-`beta` 4D SU(2) Wilson: recovered coefficient and C08-L1 status

### 5.1 Coefficient audit (`PROVED` algebra + brute-force incidence, checks §C)

For a single fine link `e`, `f = h_e - E h_e`, `h_e = chi_{1/2}(U_e) = tr U_e`, the action is `exp((beta/2) sum_p chi_{1/2}(U_p))`. A plaquette contributing at order `beta` to `P'_x f` for a cube containing `e` must contain `e` and no other cube link. With `int_{SU(2)} tr(U) tr(U A) dU = (1/2) tr A`, the conditional numerator is `(beta/2)(1/2) tr A = (beta/4) tr A`, so `||P'_x f||^2` receives `beta^2/16` per crossing plaquette (not `beta^2/4`). Exactly `n'^4` cubes contain `e`; brute-force count over `Lambda_M^4` (`M=2n'`) gives `3 n'^3` crossing cube-plaquette incidences (`n'=2: 24`, `n'=3: 81`, `n'=4: 192`), with the corner cube contributing `3`. Hence
`<f,L'f>/||f||^2 = 1 - (3 n'^3 / n'^4)(beta^2/16) + O(beta^3) = 1 - 3 beta^2/(16 n') + O(beta^3)`.
earlier report's `3 beta^2/4` for the corner cube is a factor-4 error (`beta^2/4` instead of `beta^2/16`) and its final `3/(4 n'^4)` omits the other `3n'^3 - 3` cubes; earlier report repeats `1 - 3 beta^2/(4 n'^4) + O(beta^3)` as an equality. As an asymptotic equality this is false; since `3/(16 n') > 3/(4 n'^4)` for `n' >= 2` (ratios `2, 27/4, 16` at `n'=2,3,4`), the old expression is only a non-sharp upper bound on `rho(beta)`. The strongest finite-volume lower bound is `C_A^{min,full} >= 1/rho = 1 + 3 beta^2/(16 n') + O(beta^3)`.

### 5.2 C08-L1 verdict (`OPEN` at actual-Wilson uniform level)

- The small-`beta`, fixed-legal-4D-torus separation `C_A^{min,gi}(beta) < 1 < 1/lambda_min^perp <= C_A^{min,full}(beta)` survives: `f=tr U_e - E tr U_e` lies in `K_g` (internal-vertex centre gauge transformation in `ker rho` flips `f` and fixes `c`; for non-path links `U^* f=0` by mean zero), where `P=I,T_c=0`, so the `K_g` trial forces `C_A >= 1/rho > 1`; the gi side `C_A^{min,gi}<1` follows from analytic strict positivity around the exact `beta=0` product-Haar point (earlier report). Labels: `PROVED` finite-volume perturbative, fixed torus and fixed `n'`; no uniform `beta_0` in `L` or `n'`.
- Actual 4D SU(2) Wilson `(H2)` on `A'` at `beta_W > 0`, full-space `(H2)`, `(H2)_diag`, uniform fibre/Schur constants, `(BL)`, `(X_avg)`, `(H1)`, toron fluctuations, and mass gap remain `OPEN`. Nothing in this slot proves or refutes the uniform `beta_W > 0` statement.
- Quantifier warning for consumers: full-space H2 is strictly stronger than gi H2 whenever `1/lambda_min^perp > 1` (or a `W` constraint is active); at small positive `beta` on actual 4D Wilson the gi frontier allows `C_A<1` while the full-space frontier forces `C_A>1`. Therefore a full-space result implies the gi result with the same constants (one-sided), but a gi proof does not imply a full-space bound unless `1/lambda_min^perp` and the `W`-block constants are uniformly controlled (both `OPEN`; no uniform lower bound on `lambda_min^perp` at `beta_W>0`). Conversely, full-space failure below the floor is a gauge-variant artifact, not a physical H2 obstruction.
- Separator scope: earlier report/370/492 prove `(H2)_diag` failure/non-implication only in constrained pure-link layered classes (no temporal plaquettes; singular/flat-constrained spatial law); they do not exhibit actual-Wilson H2 failure or proof. Any actual-Wilson claim must use the full isotropic finite-`beta` plaquette coupling, which those models omit.

## 6. Reproducible checks (`checks.py` -> `checks.log`, 44 PASS / 0 FAIL; `witness_2d.json`)

| Section | What is certified | Result |
|---|---|---|
| A | Exact 1D Z2 `4->2` (`(w_0,w_1)=(1,1)` and `(3,1)`) four-block counterexample: commutation, weighted self-adjointness, `Pi f_0=0`, `Q f_0=f_0`, `Pf_0=0`, `T_c f_0 !=0`, `L' W`-invariance, `W` ratios `2/3`, `6/7`, GI floor `1`, single-link lambda `1` | PASS |
| B | 2D Z2 `2x2->1x1`: trivial coarse gauge action (`W=0`); exact rational `A'^perp` witnesses with Rayleigh `<1/2` at `m=1/2` and `m=4/5`; negative full-space defect at `C_A=2`; `m=0` single-link quotient `1` | PASS |
| C | 4D brute-force counts: `n'^4` cubes per link, `3n'^3` crossing incidences, corner count `3`, `3/(16n') > 3/(4n'^4)` for `n'=2,3,4` | PASS |
| D | `d=2` corner formula `2/(2d+m^2)` gives `(1/2,2/5,1/7)` not `1/6` | PASS |
| E | Scope ceiling: no actual 4D SU(2) Wilson `beta_W>0` theorem claimed | PASS |

Reproduce from the slot directory: `python3 checks.py > checks.log` (pure Python 3 stdlib; exact `Fraction`/integer arithmetic; float power iteration is used only to propose the rational witnesses, which are then verified exactly).

## 7. Ledger status changes and errata register

- **C08-L4:** seed two-block full-space formula (`earlier report Thm 1` / C15-2) → **REFUTED as general statement (`COUNTEREXAMPLE`)**; corrected four-block criterion → **`PROVED` finite algebra**; universal `lambda_min^perp <= 1` → **`PROVED`, survives** (but not a complete full-space floor under `W-K_g` coupling and no uniform lower bound at `beta_W>0`); earlier report displayed `C_B^{min,full}(2)` values → **ERRATUM** (they are gi values; full-space infeasible); earlier report two-block consumer theorem → **ERRATUM pending repair**; earlier report/earlier report `3 beta^2/(4n'^4)` equality → **ERRATUM**, sharp `3 beta^2/(16n')`; earlier report 1D weight wording → minor erratum; earlier report d=2 `1/6` → `1/7`.
- **C08-L1:** `OPEN` (unchanged for actual-Wilson uniform `(H2)/(H2)_diag` at `beta_W>0`); finite-volume small-`beta` frontier separation `PROVED` with sharpened constant; scope ceiling enforced.

## 8. Credits (read-only inputs)

earlier report (`REPORT.md`, `z2_2x2_full_exact.py`, `z2_2x2_full_results.json`); earlier report, earlier report, earlier report, earlier report, earlier report, earlier report, earlier report reports; earlier report, earlier report reports; earlier report `PURE_GAUGE_MODES.md`; earlier report, earlier report, earlier report reports; earlier report `H2_REP` (quoted via earlier report/earlier report). No external material copied; no shared or the public repository edits; all writes confined to `the working archive report/`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
