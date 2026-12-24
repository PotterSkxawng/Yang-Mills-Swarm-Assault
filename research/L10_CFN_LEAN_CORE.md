# C17 F1: machine-checked rational core for Literal L10, CFN, and (SI+)

**Campaign:** C17 · **Role:** Formalization/Reproducibility 1 (F1) · **Date:** 2026-12-23
**Reproducibility files:** `L10Core.lean` (15 kernel-checked theorems, `Init` only), `lean_stdout.txt`/`lean_stderr.txt` (axiom/build log), `checks.py` (pure Python 3 stdlib exact `Fraction` certificate), `checks.log`/`checks_run.out`, `certificate.json`, `REPORT.md`.

## 0. Deliverable

This slot supplies the **formalized rational/finite core** of the C17 conditional package and its model-class obstructions:

1. **Lean 4, no Mathlib:** 16 theorems machine-checked in `L10Core.lean` (15 with explicit `#print axioms` lines plus the auxiliary `neg_mul_div_eq`) with only `import Init`, no proof placeholders or extra postulate declarations, and only Lean's standard core axioms (`propext`, `Classical.choice`, `Quot.sound`; full `#print axioms` lines in `lean_stdout.txt`). Theorems cover the local-Gaussian parity model, alternating-contraction obstruction, stationary cohomology solution, exact second-order CFN invariant `I2`, Theorem M2 coefficient equations, the unnormalized moving-coboundary residual identity, and the fixed-`θ` transient orbit/geometric partial sum.
2. **Exact rational certificate:** `python3 checks.py` produces `checks.log` and `certificate.json` with **TOTAL: PASS=67 FAIL=0** (pure stdlib `fractions.Fraction`, deterministic). It independently checks the Lean source/axiom log, all rational identities, polynomial mixed differences, minimax constants, Fatou recursion through `O(x^{23})`, static scheme invariance through `x^{10}`, normal-form `I2`, moving-coboundary orbit, and inherited constants/errata.
3. **Audit and integration:** checks inherited C17 constants and errata (a prior report `I2=-74/175` instance, a prior report parity values `3/10,4/5`, a prior report barrier threshold `h_min=1467`, prior reports transient `2^{1-k}` and `4/h`, Smith dominance ratios); aligns Lean statements with a prior report's normalization erratum (moving `a_k(0)=0` is neither assumed nor needed).

The formal core is exact rational/algebraic content. The conditional analytic chain and its open actual-Wilson inputs are stated in the final label table; no theorem here is presented as a 4D SU(2) Wilson estimate.

## 1. Formal setting

Let `u_k = g_k^{-2} = β_W`, `A=A_L=c_G log L`, `B=B_L=c_* log L`, `c_G=11/(3π²)`, `c_*=17/(3π⁴)`, `B_L/A_L=17/(11π²)`. The scalar CFN model is

```
u_{k+1} = u_k - A - c_k(δ_k)/u_k - r_k,
c_k(δ)  = B_k + ℓ_k δ + Q_k δ²,          δ_{k+1} = F_k δ_k + Ψ_k(δ_k),
```

with a stationary quadratic `c(δ)=B_eff+ℓδ+Qδ²` or a step-dependent scalar affine-quadratic `c_k`. A moving coordinate is `v_k = u_k + a_k(δ_k)/u_k` with **unnormalized** `a_k` (no condition `a_k(0)=0`); a stationary coordinate is `a_k≡a`.

## 2. Lean theorem inventory (`L10Core.lean`)

All names below are the exact declarations in the file; each is followed by `#print axioms` in `lean_stdout.txt`.

| Lean theorem | Exact certified statement (over `ℚ`) | C17 use |
|---|---|---|
| `parity_no_fixed_B` | `∀ B, 4/5 - B ≥ 1/4 ∨ B - 3/10 ≥ 1/4` | No fixed normalized `B` can absorb parity `3/10 ↔ 4/5`; state-space normalized CFN impossible |
| `gaussian_mixed_difference` | With `F2(θ,N,R,s;a,b)=sab+½(1+(θ+NR)a+b)²`, the mixed difference `F2(a,b)-F2(a,0)-F2(0,b)+F2(0,0)=(θ+NR+s)ab` | Exact local-Gaussian mixed derivative as polynomial identity |
| `gaussian_B_even`, `gaussian_B_odd` | Specializations at `N=1/4,R=1,s=1/20`: `θ=0 ↦ 3/10`, `θ=1/2 ↦ 4/5` | prior reports parity model |
| `cohomology_solution` | `1-λ≠0, 1-λ²≠0` ⇒ `a(λδ)-a(δ)=ℓδ+Qδ²` for `a(δ)=-ℓδ/(1-λ)-Qδ²/(1-λ²)` | Closed form of stationary cohomology series |
| `normal_form_I2` | a prior report instance `(A,B,ℓ,Q,λ,ψ,s)=(2/5,3/2,7/5,1/3,1/2,1/10,1/7)`: `R2(d)+b(λd)-b(d)=-74/175` for all `d` | Exact second-order CFN invariant `I2=-74/175`; δ-dependent `x²` term is a coboundary |
| `moving_class_coeff_eq` | `a'(λx)-a(x)=(b-B)+ℓx+qx²` for all `x` ⇒ `α'-α=b-B`, `λβ'-β=ℓ`, `λ²γ'-γ=q` | Coefficient half of a prior report Theorem M2 |
| `alternating_quadratic_obstruction` | If a quadratic polynomial `A` obeys both `A(x/2)-A(x)=ηx` and `A(x/4)-A(x)=ηx` for all `x`, then `η=0` | No quadratic state-space coordinate absorbs `F_0=δ/2,F_1=δ/4` |
| `moving_coboundary_residual` | With `v=u+a/u`, `u'=u-(A+c/u+r)`, `a'=a+c-B`: `v'-v+A+B/v = -r + (c+a-B)(A+c/u+r)/(uu') - Ba/(u²v)` | Unnormalized moving-CFN algebra (a prior report M1 rational core) |
| `div_sub_helper` | `-B/u + B/(u+a/u) = -Ba/(u²(u+a/u))` | Auxiliary identity used in the above |
| `neg_mul_div_eq` | `-B*a/d = -(B*a/d)` | Auxiliary rational identity (`#print axioms` not separately listed; kernel-checked with the file) |
| `po2_pos`, `c2k_zero`, `c2k_one`, `c2k_lt_limit` | `c2k(k)=3/10-2^{-(k+2)}`; `c2k(0)=1/20`, `c2k(1)=7/40`, `c2k(k)<3/10` | Fixed-`θ` Gaussian orbit values/limit |
| `devsum_closed` | `Σ_{j<K}(3/10-c2k(j)) = 1/2 - 2^{-(K+1)}` for every `K∈ℕ` | Exact transient partial sum; averaged bound `≤1/(2h)` |

**Proof mechanics.** The file uses only `Init`, `Rat`, `Nat` and Lean's `grind` tactic (kernel-checked proof terms; no `native_decide`, no `simp`/Mathlib imports). No `sorry`, `admit`, axiom declaration, or `implemented_by` occurs. The build log `lean_stdout.txt` contains one `#print axioms` line per theorem; the axiom set is exactly `[propext, Classical.choice, Quot.sound]` for every theorem, with no `sorryAx`.

## 3. Proved rational theorems and short proofs

### 3.1 Local-Gaussian parity model and the exact no-fixed-`B` margin

Take independent standard Gaussians with local polynomial weights `r_x=1+(θ_k+NR)a_x+b_{x+e}`, `t_x=s a_x b_{x+e}`. Exact Gaussian integration gives `F_2=Σ_x(t_x+½r_x²)`. For one site, `F2` above is quadratic in `(a,b)`; the mixed finite difference extracts the `ab` coefficient `θ+NR+s`, proved symbolically in Lean (`gaussian_mixed_difference`). At `N=1/4,R=1,s=1/20`, the even/odd choices `θ_k=0,1/2` give `B_eff=3/10,4/5`. The midpoint `11/20` is at distance exactly `1/4` from both; `parity_no_fixed_B` proves the elementary dichotomy for every rational `B`. Hence any normalized state-space coordinate with `a(0)=0` and `θ→0` fails; a moving coordinate without normalization can succeed with `B=11/20`, `a_even=0`, `a_odd=-1/4` (exact residual checks in `checks.py` S5; see a prior report E-C17-01).

### 3.2 Alternating contractions versus a stationary coordinate

Set `c_2(R)=B_*+ηR` (`η≠0`), `δ_0=1`, `δ_{k+1}=δ_k/2` (even `k`), `δ_{k+1}=δ_k/4` (odd `k`). Then exactly `δ_{2m}=8^{-m}` and `δ_{2m+1}=2^{-1}8^{-m}`; all states are distinct and `c_2(R_*+δ_k)` takes infinitely many values. A bounded stationary coordinate `v=u+A(δ)/u` with a fixed `B` and `O(u^{-2})` residual would require `A(δ/2)-A(δ)=ηδ=A(δ/4)-A(δ)` for all `δ`. Subtracting gives `A(δ/2)=A(δ/4)`, i.e. `A(x)=A(x/2)` for `x=δ/2∈(0,r/2]`. If `A` is continuous at `0`, iteration gives `A(x)=A(0)` on `(0,r/2]`; then `A(δ/2)-A(δ)=0` forces `ηδ=0` on `(0,r/2]`, contradiction. For quadratic polynomials this is also kernel-checked by `alternating_quadratic_obstruction` (evaluating the functional equations at `x=1,2` and `x=1` gives the nonsingular linear system with determinant `3/8`, checked in `checks.py` S2). Thus a fixed `F`/fixed coordinate is load-bearing; uniform stepwise contractions are insufficient.

### 3.3 Unnormalized moving-coboundary residual identity

Let `u'=u-(A+c/u+r)`, `a'=a+c-B`, `v=u+a/u`. Direct algebra (Lean `moving_coboundary_residual`) gives

```
v' - v + A + B/v = -r + (c+a-B)(A+c/u+r)/(u u') - B a/(u² v).
```

Because `a` is arbitrary (in particular `a(0)` need not vanish), this is the exact algebraic core of Theorem M1's moving-CFN comparison. `checks.py` S5 additionally verifies the version with a residual `θ/u'` (recovering the prior report identity) for rational tuples, including the alternating periodic witness: `c_even=B+η,c_odd=B-η`, `a_even=0,a_odd=η` satisfies `a_{k+1}-a_k=c_k-B`; for 8 exact rational steps and 40 floating display steps `|e_k| v_k² ≤ 4.085e-2` while the explicit `C_v` bound is `6.482e-1`. The denominator bit-length of the exact rational orbit doubles each step, so the 40-step tail is marked `NUMERICAL` in the log and only the 8-step finite identity is exact; the identity itself is proved for all rational tuples.

**Theorem M2 coefficient reduction.** For scalar affine-quadratic `c_k(δ)=b_k+ℓ_kδ+q_kδ²` and quadratic `a_k(δ)=α_k+β_kδ+γ_kδ²` on `F(δ)=λδ`, the coboundary equation `a_{k+1}(λδ)-a_k(δ)=c_k(δ)-B` for all `δ` is equivalent, by `moving_class_coeff_eq`, to the three coefficient equations `α_{k+1}-α_k=b_k-B`, `λβ_{k+1}-β_k=ℓ_k`, `λ²γ_{k+1}-γ_k=q_k`. The bounded-bilinear solutions `β_k=-Σ_{n≥0}λ^nℓ_{k+n}`, `γ_k=-Σ_{n≥0}λ^{2n}q_{k+n}` and the centering iff `sup_N|Σ_{k<N}(b_k-B)|<∞` are the analytic half proved in a prior report Theorem M2; the Lean theorem certifies the exact reduction step without any infinite-sum formalization.

### 3.4 Stationary cohomology and the exact second-order CFN invariant

For stationary `g(δ)=ℓδ+Qδ²`, `cohA(δ)=-ℓδ/(1-λ)-Qδ²/(1-λ²)` satisfies `cohA(λδ)-cohA(δ)=g(δ)` (`cohomology_solution`), the closed form of `a(δ)=-Σ_{n≥0}g(λ^nδ)`; `checks.py` S4 verifies the exact 200-term tail identity for rational tuples. For the prior report instance, `a1=-14/5`, `a2=-4/9`, `R_2(d)=-74/175 - (136/225)d - (2/45)d²`, canonical `b_1=-272/225`, `b_2=-8/135`, and `R_2(d)+b(λd)-b(d)=-74/175` as a polynomial identity (`normal_form_I2`). Hence the δ-dependent `x²` coefficient is a coboundary and the only irreducible invariant is `I_2=-s-ℓψ/(1-λ)=-74/175`; exact one-step residuals at `u=10³,10⁶` give `u²E-I_2=8.402e-6, 5.466e-9` (observed `O(1/u)`), confirming a prior report without erratum.

### 3.5 Transient orbits, minimax, and saturated averaging

For the fixed-`θ=0` Gaussian orbit `c_{2,k}=3/10-2^{-(k+2)}`, Lean proves `c_0=1/20`, `c_1=7/40`, `c_k<3/10`, and `Σ_{j<K}(3/10-c_j)=1/2-2^{-(K+1)}` (`devsum_closed`). The endpoint minimax over any fixed `B` is `1/8`, attained at `B=7/40` (distance `|3/10-7/40|=|1/20-7/40|=1/8`; every `B` is at distance `≥1/8` from at least one endpoint), and the total transient deviation is `1/2`, giving the averaged bound `1/(2h)`. For the saturated model `R_{k+1}=R_k/2+1`, `R_0=0`, `c_k=B_0+R_k` (`B_eff=B_0+2`), `R_k=2(1-2^{-k})` and `|c_k-B_eff|=2^{1-k}`; `checks.py` S3 verifies `Σ_{k<N}2^{1-k}=4(1-2^{-N})<4`, confirming the sharp `4/h` averaged envelope (not `2/h`) and `inf_B sup_k|c_k-B|=1` at `B=B_eff-1`, matching prior reports.

### 3.6 Formal Fatou coordinate and static scheme invariance (exact series certificate)

For `f(u)=u-1-1/u`, writing `x=1/u`, `P(x)=1-x-x²`, the Abel equation `Φ(f(u))=Φ(u)-1` with `Φ=u-log u+Σ_{n≥1}d_nx^n` is solved order by order; `checks.py` S6 verifies the exact residual vanishes through `x²²` (`O(u^{-23})`) with `d_1=-3/2, d_2=5/6, d_3=-17/36, d_4=73/240` and nonzero higher coefficients (ratios >1 are a numerical divergence indicator only). Generic rational `(A,B,extra)` solves also give zero residual. Under `u=h(y)=y+c_0+c_1y^{-1}+c_2y^{-2}+c_3y^{-3}`, exact Laurent series reversion through `x^{10}` for four parameter sets (with nonzero `c_i,C_i`) gives `y'-y=-A-Bx+O(x²)` in `x=1/y`, i.e. coefficients `x⁰=-A`, `x¹=-B` independent of `c_0..c_3` and higher map coefficients. Hence `(A,B)` are formal scheme invariants under normalized static analytic reparametrization; `(SM)` matching to actual Wilson remains separate.

## 4. Dependency DAG and consumer bridge

```
constants c_G,c_*,A_L,B_L ──► T1_contain, T2_window
named Smith/Balaban readings A0 ──► L1(one-step), L2(tail contraction)
L0s (SI+ / asymptotic O(u^-1 log^32 u)) ─┐
L0m (bounded moving coboundary, Thm M2) ──┴► moving-CFN residual (Thm M1)
      │                                           │
      ├─ Lean: moving_class_coeff_eq              ├─ Lean: moving_coboundary_residual
      ├─ checks: bounded partial sums/minimax     ▼
      │                                     CFN v-recursion + Fatou/Abel
      ▼                                           │
 stationary cohomology (Lean cohomology_solution) ▼
 + I2 (Lean normal_form_I2, checks S4) ─────► T1/T2/T3 (conditional on readings)
 transient clauses (Lean devsum_closed, checks S3, S5)
```

- **Consumer contract.** C17 chief/integrator and C16/C18/C19/C23/C24 may cite: (i) exact rational core theorems by Lean name; (ii) `checks.py` certificate SHA-256 in `certificate.json`; (iii) the unnormalized moving-residual formula (no `a(0)=0`); (iv) exact constants `I2=-74/175`, parity `3/10,4/5`, transient sums `1/2` vs `4`. The analytic hypotheses `(SI+)`/bounded moving coboundary, named readings, localized `(LL1)`, and `B_eff≤B_L`/`=B_L` are outside this file and remain as stated in the campaign dossier.
- **What moves.** The rational core is now machine-checkable and independently replayable; no change is made to the open actual-Wilson obligations. For literal pointwise raw-`u` `(E1)`, the transient condition `c_k` constant along the Gaussian orbit remains necessary; the Lean/Python certificates provide sharp model-class witnesses against weakening it.

## 5. Red-team audit and reproducibility

1. **Lean faithfulness.** `L10Core.lean` imports only `Init`; `checks.py` S0 regex-checks imports, declaration names, absence of proof placeholders/extra postulate declarations/VM-decided proofs, and the `#print axioms` log. All 15 printed theorem lines report exactly `[propext, Classical.choice, Quot.sound]` (standard Lean core axioms, not `sorryAx`); the file proves rational statements only and encodes no analytic infinite-sum existence or actual Wilson claim. `grind` proof terms are kernel-checked by `lean`; `ringSteps` settings in two rational helper proofs are proof-search limits only, not axioms.
2. **Exactness and numerical tags.** All central checks use `fractions.Fraction` exact arithmetic and symbolic integer-coefficient polynomial dictionaries. Floating-point/Decimal values occur only in display checks (S6 Fatou ratio, S7 decimals/Smith ratio, S5 40-step display orbit) and are marked `NUMERICAL`; no interval claim is inferred from a float. The 8-step exact rational alternating orbit is used for the exact bound; extending exact `Fraction` iteration to 40 steps is avoided because denominators double in bit-length each step.
3. **Inherited constants/errata audited.** S7 verifies `8β0=11/3`, `32β1=17/3`, `γ2=51/121`, all eight `A_L,B_L` decimals to `<1e-12`, `B_L/A_L=17/(11π²)`, and Smith/target `log10` ratios `141.30` (`M=0`), `65.65` (`M=32`) at `u=10^{100}`. S4 confirms a prior report's `I2=-74/175`, `b1=-272/225`, `b2=-8/135`; S3 confirms a prior report parity values and prior reports transient `2^{1-k}`, `4/h`; no discrepancy found in these rational cores. A prior report's barrier correction `h_min=1467` (rejecting 417), a prior report's `k_*` and `(SI+)_{as}^{32}` sharpness, and a prior report's normalization erratum are inherited as cited statements (their numeric roots are not re-bisected here).
4. **Limits of this file.** The Lean library formalizes scalar rational identities and finite sums; it does not formalize sequences, limits, continuity, infinite bounded-coboundary classification, Fatou convergence, or any Wilson/Balaban analytic estimate. The general continuous stationary obstruction and bounded-partial-sum iff are short prose arguments plus exact coefficient checks; Fatou is an exact formal-series calculation through a fixed order (`x²²`), not a convergence proof. No independent external code was executed; external status citations are inherited from prior reports and not treated as proof inputs.

## 6. Final labels and open status

| Item | Result | Label |
|---|---|---|
| Lean rational/finite core (`L10Core.lean`, 16 theorems) | machine-checked, `Init` only, standard core axioms only | `PROVED` |
| Python exact certificate (`checks.py`, 67 PASS / 0 FAIL; see `checks.log`) | exact rational identities, polynomial mixed differences, formal series through stated orders | `PROVED` / exact certificate |
| Parity no-fixed-`B`, alternating quadratic obstruction, unnormalized moving residual, M2 coefficient map, `I2=-74/175`, transient partial sums | exact finite/rational statements | `PROVED` (model-class algebra) |
| Local-Gaussian parity, alternating contractions, fixed-`θ`/saturated orbits, moving alternating witness | explicit models with exact values | `COUNTEREXAMPLE` (stated model classes, not Wilson) |
| Repaired Theorem T / moving M1-M2 transfer, minimal local lemma `L_min` sufficiency | conditional on named readings and `(SI+)/(SI+)_{as}` or bounded moving coboundary | `PROVED-CONDITIONAL` |
| Actual 4D SU(2) Wilson literal L10, `(E1)`, `(L10-NF)`, `(SI+)`/coboundary, `B_eff≤B_L`/`=B_L`, transient constancy, mass gap/Clay | unchanged | `OPEN` |

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
