# Campaign C12 Consumer Contract: L10 / (E1) / (SI+) / Transients for the E, Mass-Gap, and H2 Consumers

## Integrator card

- **Exact claims/labels:**
  - **Scope-typed consumer dependency certificate (PROVED graph / exact arithmetic):** 39 nodes, 32 edges, acyclic; a single consumer leaf `E_INTERFACE`; **zero** edges or paths from any Campaign C12 output to `MASS_GAP`, `H2_C08`, or the independent `E_SEED`, `SHOOT`, `UV_TRANSFER`, `VOLUME_P0`, `OPEN31_DILATION`, `OPEN33_OPE` roots; exact OPEN cut-set of 8 leaves: `UP_PRINT, UP_SMITH_READINGS, UP_O4C_LOC2, UP_L1_ONESTEP, UP_L2_CONTRACTION, UP_HET_SCALAR, UP_BEFF, UP_TRANSIENT`.
  - **Consumer-ready conditional statements for E: C12-E-1..C12-E-4 (`PROVED-CONDITIONAL`; actual 4D SU(2) Wilson `OPEN`):** T1 forward containment under `B_eff <= B_L`; T2 two-sided normal-form window under `B_eff = B_L`; T3 literal pointwise `(E1)` only with the transient clause; averaged bound with `C_avg = 3C_a + 2C_theta/A_L`. Exact constants below.
  - **Mass gap and H2:** no C12 theorem supplies an input (`PROVED` no-edge graph certificate); both remain `OPEN` and independent.
  - **Overclaim/errata corrections (PROVED exact/line-locked):** lock-free minimal package for T1/T2 (the `b_k ≡ A_L` lock is not necessary); stale public ratio `17/(22π^2)` corrected to `17/(11π^2)`; uniqueness proof in the sharp-heterogeneity seed requires a Lipschitz repair; autonomy language corrected to `PROVED-CONDITIONAL` on a reading; `C_v` labelled an improved explicit constant, not optimal.
- **Scope:** Every actual 4D SU(2) Wilson statement (`(SI+)`, bounded moving coboundary, actual scalar condition, `B_eff <= B_L`/`= B_L`, transient constancy, literal L10/`(E1)`, mass gap, H2) remains `OPEN`. All proved results are exact algebra, difference-equation theorems, model-class counterexamples, or a machine-checked dependency graph. No toy, finite-model, conditional, or adjacent-dimension result is presented as a Wilson theorem.
- **Constants:** `c_G = 11/(3π^2) = 0.3715110066885718…`; `c_* = 17/(3π^4) = 0.0581738994432112…`; `γ_2 = 51/121`; `B_L/A_L = 17/(11π^2) = 0.1565872838108857…`; `A_L(3) = 0.4081465573235253`, `B_L(3) = 0.0639105608080548`; `A_L(13) = 0.9529069178957410`, `B_L(13) = 0.1492131059978967`; `C_v` versions in §2; `C_avg = 3C_a + 2C_theta/A_L`; `P(3) = 1.4680135968503796`, `P(13) = 1.1793020131482`; saturated partial sum `4(1−2^{−N}) < 4`, minimax `1`, averaged sharp constant `4/h`; `k_*` formula in §2.
- **Files:** `REPORT.md`, `checks.py` (pure Python 3 stdlib, deterministic; 52 PASS / 0 FAIL expected), `checks.log`.
- **One-line public summary:** Scope-typed consumer contract and overclaim audit for the L10/(E1)/(SI+) conditional chain: exact theorem statements, constants, cut-set, and zero-edge certificate for E, mass gap, and H2.
- **Opening exploited:** the six report C17 synthesis reports (normalization-free moving CFN, weighted forcing, moving-coboundary characterization, two-scale lock removal, sharp heterogeneity hierarchy, scalar reduction) plus the C17 consumer DAG; these had no typed E/mass-gap/H2 scope gate, no exact cut-set, and cross-seed contradictions on the lock, `C_v`, and public constants.
- **Ledger item moved:** C12-L8 (Bridge to C11/C13/C14/E with exact dependency DAG) moved from `OPEN` to a decided conditional-interface verdict: exact typed dependency DAG, 8-leaf cut-set, consumer-ready E statements, and zero-edge mass-gap/H2 boundary; scope labels for C12-L1..L7 enforced with 5 concrete erratum corrections. Actual-Wilson ledger items remain `OPEN`.

---

## 0. Delivered results (one screen)

1. **Typed consumer graph (`PROVED` graph / exact arithmetic).** The C12 outputs form a DAG of 39 nodes and 32 edges. `E_INTERFACE` is a leaf consumer card, reached only through conditional T1/T2/T3/averaged nodes and exactly 8 OPEN leaves. `MASS_GAP` and `H2_C08` are isolated independent roots with **0 incoming and 0 outgoing edges**; `E_SEED`, `SHOOT`, `UV_TRANSFER`, `VOLUME_P0`, `OPEN31_DILATION`, `OPEN33_OPE` are also isolated. No path exists from any C12 output to any of them.
2. **Consumer-ready statements for E (`PROVED-CONDITIONAL`, actual Wilson `OPEN`).** C12-E-1 (T1 containment), C12-E-2 (T2 window), C12-E-3 (T3 literal `(E1)` iff transient), C12-E-4 (averaged bound), with explicit constants and hypotheses in §3. They are conditional on named Smith/Balaban readings, the actual-Wilson one-step expansion, fixed-Banach contraction, a heterogeneity clause, and coefficient matching; they are not actual-Wilson theorems.
3. **Consumer boundary for mass gap and H2 (`PROVED` no-edge certificate).** No C12 result contributes any mass-gap or H2 input. Mass-gap consumers must use the independent roots `E_SEED`, `(I1)`, `(I2)`, `SHOOT`, `UV_TRANSFER` (and H2 is owned by C08 independently). Any statement assigning a C12 result to mass gap or H2 is a scope error.
4. **Errata/overclaim corrections.** Five concrete corrections in §4, including one cross-seed minimality contradiction (lock in `L_min^C17` vs lock-free two-scale theorem), one proof-hypothesis gap (uniqueness), one scope-language overstatement (autonomy), one constant-status wording correction (`C_v` not optimal), and one stale public ratio confirmed at exact lines in two public files.
5. **Reproducible checks.** `checks.py` (pure stdlib: `fractions`, `math`, `os`) verifies constants, model arithmetic, graph acyclicity, path/cut-set isolation, label gates, and line-locked source claims; 52 PASS / 0 FAIL.

---

## 1. Opening exploited → result → ledger change

**Opening exploited.** The report C17 seed corpus consists of six overlapping syntheses and their check suites. It established exact abstract/model-class theorems (moving-CFN M1, scalar classification M2, scalar reduction Theorem A, lock-free two-scale Theorem 1, weighted-forcing comparison, log-log hierarchy) and model-class counterexamples (alternating, block-drift, saturated transient). However, it left: (i) no consolidated consumer interface separating actual-Wilson `OPEN` targets from abstract/model-class results; (ii) no exact cut-set for the E, mass-gap, and H2 consumers; (iii) cross-seed contradictions and stale public statements that a consumer could quote out of scope.

**Result.** A scope-typed consumer contract with explicit statements/constants for E and a machine-checked zero-edge boundary for mass gap and H2; exact cut-set of 8 OPEN leaves; five corrected overclaims/errata. All arithmetic and graph claims are checked in `checks.py`.

**Ledger status change.** C12-L8 moves from `OPEN` to a decided bridge verdict (exact dependency DAG + cut-set + consumer statements + scope gate). C12-L1..L7 labels are enforced: abstract/model-class results may be consumed only as `PROVED` abstract or `COUNTEREXAMPLE` model-class; actual-Wilson targets remain `OPEN` / `PROVED-CONDITIONAL` on named readings.

---

## 2. Constants

### 2.1 Dictionary (exact identities and decimal values; checked)

```
c_G = 11/(3π^2) = 0.3715110066885718…        c_* = 17/(3π^4) = 0.0581738994432112…
γ_2 = c_*/c_G^2 = 51/121 = 0.4214876033057851…
B_L/A_L = c_*/c_G = 17/(11π^2) = 0.1565872838108857…
A_L = c_G log L,   B_L = c_* log L
L=3:  A_L=0.4081465573235253…,  B_L=0.0639105608080548…
L=13: A_L=0.9529069178957410…,  B_L=0.1492131059978967…
```

Exact rational identities checked: `8β_0 = 11/3`, `32β_1 = 17/3` (with `β_0=11/24`, `β_1=17/96`), `β_1/(2β_0^2)=51/121`. The public ratio `17/(22π^2)` is exactly factor 2 below the correct `17/(11π^2)`.

### 2.2 Moving-CFN remainder constants (three valid explicit versions; not interchangeable)

For `v_k = u_k + α_k + a_k(δ_k)/u_k` (two-scale) or `v_k = u_k + a_k(δ_k)/u_k` (stationary leading lock), the fixed-coefficient recursion is

```
v_{k+1} = v_k − A − B/v_k + e_k,   |e_k| ≤ C_v v_k^{-2}(1+log v_k)^M.
```

- **Improved explicit constant (sharp-heterogeneity seed Thm 1; valid under its margin):**
  `C_v = (16/9)[ 2^M(C_r+2C_θ) + 3A(|B|+C_c+C_a) + (4/3)|B|C_a ]`,
  for `U_* ≥ max(3A, 4C_a, 1)` and step margin `A − C_c/U_* − C_r U_*^{-2}(1+log U_*)^M ≥ A/2`; `C_θ = L_a C_ψ`.
  At the seed test tuple `A=2/5, B=1/16, C_c=13/80, C_a=1/10, M=0, C_r=C_θ=0`, this equals `478/675 = 0.70815`, strictly below the inherited `317/100 = 3.17` (`checks.py` S1). It is an **improved explicit constant, not proven optimal**.
- **Normalization-free moving-CFN constant (report moving-CFN synthesis; valid under its own thresholds `U_* ≥ max(4,3A,4C_a)`):**
  `C_v = 4[ 6A(|B|+C_c+C_a) + 2|B|C_a + 2^M(C_r+4C_θ) ]`.
- **Two-scale lock-free constant (two-scale seed Thm 1):**
  `C_v = 4[ 2|B|(K+Δ) + 2K(C_a+C_c) + 2^M(C_r+2C_θ) ]`, with `K = A + 2E + C_c + C_r U_*^{-2}(1+log U_*)^M`, `Δ = E + C_a`, and Smith leading primitive `|α_k| ≤ E`.
- **Averaged bound:** `|Σ_{j<N}(c_j(δ_j)−B)/u_j| ≤ C_avg/U_*`, `C_avg = 3C_a + 2C_θ/A_L = 3C_a + (2/A_L)Lip(a)C_ψ`.
- **Pinning constant:** `P = exp(B/(U_* h) + B/A^2)`; at `U_*=5, h=50`: `P(3)=1.4680135968503796`, `P(13)=1.1793020131482`.
- **Saturated transient model** `c_{2,k}=B_L−2^{1−k}`: `Σ_{k<N}2^{1−k}=4(1−2^{−N})<4`, `inf_B sup_k |c_{2,k}−B| = 1` (attained at `B_L−1`); averaged sharp envelope `4/h`. Fixed-θ Gaussian model `c_{2,k}=B_L−2^{-(k+2)}`: `Σ 2^{-(k+2)}<1/2`, minimax radius `1/4`.
- **Transient layer formula (inherited, formula-level):** `k_*(u_0)=max(0,⌈[log(C_{a,1}u_0)−log C_r−M log(1+log U_*)]/|log ρ|⌉)`, `C_{a,1}=‖ℓ‖r/(1−ρ)+‖Q‖r^2/(1−ρ^2)`. At `M=32,u_0=200` the seed reports `k_*=0`; the prose value `55` is an inherited erratum (from `M=0`).
- **Numerical thresholds:** inherited `NUMERICAL` root values (e.g. `log10 U_* = 29.793447` at `L=13`, `30.032242` at `L=3`, `M=32, C_r=1`) are envelope thresholds, not Wilson bounds; they are not re-derived here.

---

## 3. Consumer-ready theorem statements

All statements in this section are **`PROVED-CONDITIONAL`** and apply to actual 4D SU(2) Wilson theory **only if** all named open inputs are supplied. None is an unconditional actual-Wilson theorem.

### 3.1 C12-E-1 - Conditional forward containment input for E (`PROVED-CONDITIONAL`; actual Wilson `OPEN`)

**Hypotheses.** Let `G=SU(2)`, odd block factor `L ≥ 13` (illustrative `L=3`), `u_k = g_k^{-2} = β_W`, `u_{k+1}=u_k−β^B_{k+1}`. Assume:
1. named Smith/Balaban readings `(B1)-(B3)(d)`, `(B5')`, `(F1-lin)`, `(CH2)`, `(O4a)`, `(O4b+)`, and uniform-in-`R` `(O4c)`/`(LOC2*)` readings `(W),(H),(A),(TL)` with `E`-norm embedding on `R_*^G+B_r`;
2. actual-Wilson one-step expansion `(L1*)`: `β^B_{k+1}=b_k+c_k(δ_k)/u_k+r_k`, `c_k(δ)=c_k(0)+ℓ_k(δ)+Q_k(δ,δ)`, uniform bounds, `|r_k| ≤ C_r u_k^{-2}(1+log u_k)^M` (`M=32` in the Smith route);
3. tail dynamics `(L2)`: `δ_0=R_0−R_*^G ∈ B_r`, `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k) ≤ ρ<1` in a fixed Banach norm, `sup‖Ψ_k‖ ≤ C_ψ/u_k`, tube closure `ρr+C_ψ/U_* ≤ r`;
4. a heterogeneity clause: exact `(SI+)`, tube-uniform `(SI+)_as^32`, or bounded un-normalized moving coboundary `(MC)/(H2)`, or for coarse conclusions only bounded weighted summability `(H3)`;
5. leading cumulative bound `(L0*)`: Smith's `|Σ_{j<n}(b_j−A_L)| ≤ E < ∞` (automatic from `(B1)-(B3)`, replaces the lock `b_k ≡ A_L`);
6. coefficient match: `B_eff ≤ B_L`.

**Conclusion.** There exist fixed `r,U_*,ρ,C_r,C_ψ`, bounded `ℓ,Q`, and `B_eff=c_2(R_*^G)` such that for every admitted history with `u_k≥U_*` and tuned initial data `v_0=Φ_{B_L}^{-1}(Φ_{B_L}(h)+N)` (`v_k=u_k+α_k+a_k(δ_k)/u_k`, `|α_k|≤E`), one has `u_k≥U_*` for all `0≤k≤N` and

```
u_N ≥ h − C_h^† − E − C_a/h        uniformly in N.
```

The terminal shift is enlarged **additively** by the leading primitive bound `E`, not multiplicatively; `B` itself is unchanged. Constants are in §2.1-2.2.

**Source.** Two-scale lock-free theorem (earlier report Thm 1 / Cor 1), moving-CFN theorem (earlier report Thm M1), scalar reduction (earlier report Thm A). **Label:** `PROVED-CONDITIONAL`; actual Wilson `OPEN`.

### 3.2 C12-E-2 - Conditional two-sided normal-form window (`PROVED-CONDITIONAL`; actual Wilson `OPEN`)

Under the same package with coefficient match `B_eff = B_L`, in the normal-form coordinate `v`,

```
|v_N − h| ≤ 2 A_L Δ(h),        |u_N − h| ≤ 2 A_L Δ(h) + E + C_a/h
```

(remove `E` in the stationary lock case). Constants are independent of `N,k`, torus, and history in the tube. **Caution:** this is a window in `v`; it does not by itself give literal pointwise `(E1)` in the physical coordinate `u`.

### 3.3 C12-E-3 - Literal pointwise `(E1)` requires the transient clause (`PROVED-CONDITIONAL`; actual Wilson `OPEN`)

Under C12-E-2 with `B = B_L`, literal fixed-`B` pointwise `(E1)` in physical `u`,

```
β^B_{k+1} = A_L + B_L/u_k + r_k,   |r_k| ≤ C_* u_k^{-2}(1+log u_k)^M,
```

holds for all admitted histories **if and only if** the transient condition holds:

```
(T_center)  c_{2,k}(R_k^G) = B_L   for every fixed k ≥ 0,
```

where `R_k^G = R_*^G + F_k⋯F_1(δ_0)` (sufficient: centered `δ_0=0` or vanishing orbit feedback). Without `(T_center)`, T2 still holds in `v`, but literal pointwise `(E1)` fails for every fixed `B`. This is realized in exact model classes: the saturated block-map model with `(SI+)` and `B_eff=B_L` has `c_{2,k}=B_L−2^{1−k}` and `inf_B sup_k|c_{2,k}−B|=1`; the fixed-θ Gaussian model gives `c_{2,k}=B_L−2^{-(k+2)}` and fails `(E1)` at `k=0` (`log10` residual ratio `≈24.65` at `u=10^{100}, M=32`). **Consumer rule:** never infer `(E1)` from T1/T2 alone.

### 3.4 C12-E-4 - Averaged bound (`PROVED-CONDITIONAL`; actual Wilson `OPEN`)

Under C12-E-1 with `(MC)` and `C_θ = L_a C_ψ`,

```
|Σ_{j<N}(c_j(δ_j)−B)/u_j| ≤ C_avg/U_*,     C_avg = 3C_a + 2C_θ/A_L = 3C_a + (2/A_L)Lip(a)C_ψ.
```

This is a history-averaged control only; it gives no pointwise coefficient value and no proof of `B_eff ≤ B_L` or `B_eff = B_L`.

### 3.5 Mass-gap consumer statement (`PROVED` no-edge; mass gap `OPEN`)

**C12-MG-0.** No Campaign C12 theorem, including M1/M2/Theorem A/two-scale moving CFN/weighted forcing/log-log hierarchy/saturated models, is an input to the mass-gap theorem. In the typed graph, `MASS_GAP` has in-degree `0` and out-degree `0`; the independent roots are `E_SEED`, `(I1)`, `(I2)`, `SHOOT`, `UV_TRANSFER`, `VOLUME_P0` (and `H2`/C08 separately). Accordingly, mass gap is `OPEN` and cannot be derived by a shortcut through L10/CFN/averaged bounds.

### 3.6 H2 consumer statement (`PROVED` no-edge; H2 `OPEN`)

**C12-H2-0.** No C12 theorem is an H2 input and H2 does not feed any C12 node. `H2_C08` has in-degree `0` and out-degree `0`; H2 is owned independently by C08 (`H2/H1/BP_loc`). Any claim that C12 produces H2 or that H2 feeds C12 is a scope error.

### 3.7 Exact OPEN cut-set of `E_INTERFACE`

Deleting the following 8 OPEN leaves removes every OPEN-to-`E_INTERFACE` path; each is necessary in the graph:

1. `UP_PRINT` - print/page verification of Balaban/Smith inputs;
2. `UP_SMITH_READINGS` - `(B1)-(B3)(d)`, `(B5')`, `(F1-lin)`, `(CH2)`;
3. `UP_O4C_LOC2` - `(O4a)`, `(O4b+)`, uniform-in-`R` `(O4c)`/`(LOC2*)` readings and embedding;
4. `UP_L1_ONESTEP` - actual-Wilson localized one-step expansion `(L1*)`;
5. `UP_L2_CONTRACTION` - actual-Wilson fixed-Banach contraction with `O(1/u)` generation;
6. `UP_HET_SCALAR` - actual-Wilson heterogeneity/scalar condition (`(SI+)`, `(SI+)_as^32`, bounded moving coboundary, or weighted summability for coarse);
7. `UP_BEFF` - actual-Wilson coefficient match `B_eff ≤ B_L` or `= B_L` (C11-L4/L6 input);
8. `UP_TRANSIENT` - actual-Wilson Gaussian-orbit transient constancy for T3.

All actual-Wilson targets (`LMIN_LOCKFREE`, `CFN_COND`, `T1_CONTAIN`, `T2_WINDOW`, `T3_E1`, `AVG_BOUND`, `EXIT_BLOCK`, `E_INTERFACE`) are labelled `PROVED-CONDITIONAL` or `OPEN`; none is `PROVED`.

---

## 4. Overclaim and errata corrections

### O1. Lock `b_k ≡ A_L` is not necessary for T1/T2 (cross-seed minimality contradiction; `ERRATUM` + repair)

The sharp-heterogeneity seed states a “Minimal local lemma `L_min^C17`” whose clause `(L1)` is “One-step expansion with lock” and includes `b_k ≡ A_L` (line-locked at `the working archive report/REPORT.md:72`). The two-scale seed proves the opposite: the one-loop lock is **NOT necessary** for the normal-form/containment/two-sided-window conclusions (line-locked at `the working archive report/REPORT.md:15`) because Smith's cumulative bound gives a bounded primitive `α_k=B_k−A_L k`; the lock “is **not needed** for T1/T2/T3-in-normal-coordinate” (`the working archive report/REPORT.md:115`) and remains necessary only for raw fixed-coordinate pointwise `(E1)`.

**Correction.** For coarse/T1/T2 consumer statements use the lock-free package `L_min++` of the two-scale seed (clauses `(L0*)`, `(L1*)`, `(L2)`, `(L3)`, optional `(T)`); do not list `b_k ≡ A_L` as a necessary hypothesis for T1/T2. The lock remains needed for literal physical-coordinate `(E1)` (`T3`). **Status:** `PROVED` erratum; consumer statements C12-E-1/2 use the lock-free form.

### O2. Stale public ratio `17/(22π^2)` (line-locked exact erratum)

Two public files state `c_*/c_G = 4β_1/β_0 = 17/(22π^2)` (`research/L10_REGION.md:39`) and `B_u/A_u=B_x/A_x=β_1/β_0=17/(22π^2)` (`research/ANALYTIC_RG_REMAINDER.md:382,413`). Exact arithmetic gives

```
c_*/c_G = B_L/A_L = [17/(3π^4)]/[11/(3π^2)] = 17/(11π^2) = 0.1565872838108857…
stale value 17/(22π^2) = 0.0782936419054428…  (exactly factor 2 low)
```

With standard `β_0=11/(24π^2)`, `β_1=17/(96π^4)`, `β_1/β_0=17/(44π^2)`, `B_x/A_x=17/(44π^2)`, and `B_u/A_u=4 B_x/A_x=17/(11π^2)`. **Correction:** replace the stale ratio with `17/(11π^2)` for `c_*/c_G` and `B_L/A_L`; do not quote `17/(22π^2)` as `B_u/A_u`. **Status:** `PROVED` exact/line-locked erratum (already flagged as stale public copy; confirmed here with exact factor and lines).

### O3. Uniqueness proof silently assumes `Ψ_k(0)=0` (proof-hypothesis gap; `ERRATUM` + repair, conclusion survives)

The sharp-heterogeneity seed setting assumes only `δ_{k+1}=F_k(δ_k)+Ψ_k(δ_k)`, `F_k(0)=0`, `Lip(F_k)≤ρ<1` (`the working archive report/REPORT.md:82`) with no `Ψ_k(0)=0` hypothesis. Its uniqueness sentence then evaluates at `δ=0` using “(`F_k(0)=0, Psi_k(0)=0`)” (`the working archive report/REPORT.md:113`), an unstated extra assumption.

**Repair.** Subtract the two coboundaries at `δ=0`; the increment has the extra term `a'_{k+1}(Ψ_k(0))−a'_{k+1}(0) − (a_{k+1}(Ψ_k(0))−a_{k+1}(0))`, bounded by `2L_a C_ψ/u_k`. This is `O(u_k^{-1})=o(1)` per step; summing `N` terms gives at most `O(log N)=o(N)` (the θ term is `O((log N)^{M+1})=o(N)`). Hence `d_N(0)−d_0(0)=N(B−B')+O((log N)^{M+1})` still forces `B=B'`. **Status:** proof repaired; uniqueness remains `PROVED`. Consumer statements may cite uniqueness after adding this Lipschitz term (as in the moving-CFN seed).

### O4. Autonomy “OPEN only until line-checked” is scope downplaying (`ERRATUM` of wording)

The weighted-forcing seed writes that actual Wilson `(SI+)` “is `OPEN` only until the absence of an explicit `k` dependence in the pure-background functional is line-checked (and the named `(B5')/(O4c)` readings verified)” (`the working archive report/REPORT.md:11`). The autonomy reduction is `PROVED-CONDITIONAL` on an autonomy reading; it is not an actual-Wilson proof, and even the line-check would leave the named readings and the actual one-step/contraction/coefficient inputs open.

**Correction.** Consumer wording: “Autonomy of the rescaled step map is a structural reading that would imply `(SI+)` conditional on the named readings; actual-Wilson `(SI+)` remains `OPEN` and no line-check alone discharges the other cut-set leaves.” **Status:** `PROVED` scope correction.

### O5. `C_v = 478/675` is improved, not proven optimal (`wording correction`)

The sharp-heterogeneity seed calls its constant “sharpened” and gives `478/675 < 317/100` at a normalized test tuple. The arithmetic comparison is exact (`checks.py` S1), but no lower bound or optimality proof is supplied; and the constant is valid only under its stated margin (`U_* ≥ max(3A,4C_a,1)`, step margin). **Correction:** call it an **improved explicit constant under its margin**, not sharp/optimal; do not compare it to the other two `C_v` formulas without matching `C_r`, `C_θ`, `M`, and threshold hypotheses.

### O6. Other scope gates already enforced

- T3 `(E1)` cannot be inferred from T2 or from `(H0)/(SI+)` without the transient clause (saturated and fixed-θ Gaussian models).
- `(SI)` alone, pointwise-at-origin `O(1/u)` weakening, and step-index convergence `c_{2,k}→B` are insufficient (model-class counterexamples).
- Saturated/alternating/block-drift/slow-forcing examples are **model-class counterexamples**, never 4D SU(2) Wilson counterexamples.
- Numerical thresholds T1-T6 are `NUMERICAL` envelope roots, not Wilson bounds.

---

## 5. Checks and reproducibility

`checks.py` (pure Python 3 stdlib; deterministic; reads only fixed repository files for the line-locked S4 audit) prints per-check PASS/FAIL lines and a final summary. Sections:

- **S0 (12 checks):** exact `β_0,β_1` rational identities, `γ_2=51/121`, `c_G`, `c_*`, `B_L/A_L=17/(11π^2)`, numerical `A_L,B_L` at `L=3,13`, stale-ratio factor 2.
- **S1 (8 checks):** `C_v` at the seed test tuple (`478/675 < 317/100`), step margin and `U_*` condition, `P(3)=1.4680135968503796`, `P(13)=1.1793020131482`, `C_avg` identity.
- **S2 (9 checks):** exact saturated partial sum `4(1−2^{−N})<4`, minimax radius `1`, first saturated values, fixed-θ Gaussian `M_0<1/2` and minimax `1/4`, alternating mean `11/20` and minimax `1/4`, raw residual ratios `24.65` and `23.35` in log10.
- **S3 (15 checks):** 39-node/32-edge graph edge validity, acyclicity, isolated independent roots (`E_SEED`, `SHOOT`, `UV_TRANSFER`, `VOLUME_P0`, `MASS_GAP`, `H2_C08`, `OPEN31_DILATION`, `OPEN33_OPE`), zero C12→E-seed/mass-gap/H2 path, zero in/out edges for H2 and mass gap, leaf `E_INTERFACE`, 20 required paths, label domain, PROVED-scope gate, no actual-Wilson node labelled PROVED, every conditional node has an OPEN ancestor, exact 8-leaf cut-set and disconnection, isolated COUNTEREXAMPLE witnesses.
- **S4 (8 checks):** line-locked stale ratio in `L10_REGION.md:39` and `ANALYTIC_RG_REMAINDER.md:382,413`; lock in `L_min^C17` at `earlier report:72` vs refutation at `earlier report:15,115`; missing `Ψ_k(0)=0` hypothesis at `earlier report:82,113`; autonomy wording at `earlier report:11`; two-scale Theorem 1 present at `earlier report`.

Expected output: **SUMMARY PASS=52 FAIL=0** (`checks.log`).

---

## 6. Limits and consumer prohibitions

1. **No actual-Wilson promotion.** Every actual 4D SU(2) Wilson target in this campaign - `(SI+)`, bounded moving coboundary, actual scalar condition `(L3^Σ)`, `B_eff ≤ B_L`/`= B_L`, transient orbit constancy, literal L10/`(E1)`, `(L10-NF)`, UV transfer, mass gap, H2, the Clay problem - remains `OPEN`. The only unconditional statements are abstract difference-equation/algebra theorems, exact arithmetic, line-locked source errata, and model-class counterexamples.
2. **E consumer may consume only the conditional cards.** Use C12-E-1..C12-E-4 with all 8 cut-set leaves named. Do not cite C12 as proving E, existence, or a mass-gap/H2 input.
3. **Mass gap and H2 have zero C12 edges.** Any document that routes C12/L10/CFN into mass gap or H2 is wrong; those consumers remain on their independent roots.
4. **Model-class witnesses are not Wilson counterexamples.** Saturated/alternating/block-drift/slow-forcing/Gaussian examples are finite-dimensional or scalar models; they demonstrate logical separations of hypotheses, not properties of the 4D SU(2) Wilson measure.
5. **Inherited numerical thresholds are not certified Wilson bounds.** They are proof-envelope roots under normalized `M=32, C_r=1` inputs and are labelled `NUMERICAL`.
6. **Credits.** External credits are inherited unchanged from the report C17 synthesis and report survey (Smith Zenodo 24094979 CC-BY-4.0; Balaban RG papers; an external public claim `yang-mills-group/YM` commit `319ecd5274241200b27bb5b143a59133fd670ea6` Apache-2.0; Shoal issues #8/#11; Alpöge-Sussman cite-only; da Silva Jr Zenodo 25508176 MIT; Goldstein-Guevara QED3 Apache-2.0; Francescato 3D SU(2) CC-BY-4.0; rStation cite-only). None supplies an actual-Wilson L10, `(SI+)`, `B_eff`, mass-gap, or H2 input; no unlicensed material was copied.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
