# report - Sharp `/4` R9 margin-scale optimizer, `C_B*` closure algebra, and seam row-sum identities: Lean 4 formalization + exact-rational reproduction suite

**Slot:** report (Campaign C23: Lean formalization megaproject, statement fidelity, verification CI; role E3) · **Wave:** report · **Date:** 2026-12-23
**Labels:** `PROVED` = kernel-checked in Lean 4 with axiom audit, or exact rational identity proved in text / exact `Fraction` check; `NUMERICAL` = Decimal evaluation only; `COUNTEREXAMPLE` = explicit false printed claim or regime misclassification witness; `OPEN` = not proved. **Nothing here is a proof about the actual 4D SU(2) Wilson measure.**

---

## 0. Verdict at a glance

1. **New Lean 4 kernel core (`PROVED`, no `sorry`/`axiom`/`native_decide`, standard axioms only).**
   - `lean/YM/W38_382/Core.lean`: **24 theorems** (20 substantive) formalizing the report **sharp `/4`** R9 closure and margin-scale optimizer, which was not previously formalized anywhere in the public Lean tree (the public `YM.W37_377` core only formalizes the older lossy `/16` optimizer).
   - `lean/YM/W38_382/Seam.lean`: **13 theorems** formalizing the report seam/overlap row-sum polynomial identities `T_full = 16 R_cut + (72n^2−200n+143)` and `72n^2−200n+143 = 72(n−25/18)^2+37/9 > 0`, plus the displayed values.
   - `AxiomAudit.lean` audits all **37** declarations: every one depends only on `[propext, Classical.choice, Quot.sound]`; **0 `sorryAx`**; banned-token scan clean (`checks.py`).
2. **Independent pure-stdlib reproduction suite (`PROVED` exact algebra; `NUMERICAL` table replay):** `python3 checks.py` → `checks.log`, **60 PASS / 0 FAIL** (deterministic; no third-party imports). It re-derives the closure identity, extremizer Gram frontier, threshold/uniqueness/monotonicity/boundary-dominance grids, reproduces all 9 rows of report `old_vs_new.csv`, and checks the seam and report arithmetic spot constants.
3. **Statement-fidelity discrepancy exposed (`COUNTEREXAMPLE` to old-threshold regime classification).** The public Lean tree's `YM.W37_377.K1star = n0(1−a)^2/(16(1+a))` is the old report threshold; the sharp report threshold is **4× larger**: `K1star4 = n0(1−a)^2/(4(1+a))`. At `n0=2, a=0, K1=3/16 ∈ (1/8, 1/2]`, the old `/16` optimizer is in the interior regime (`m≈1.366, ϖ≈0.07928`) while the sharp `/4` optimizer is at the boundary (`m=1, u=2, K∞=3/8, ϖ=0.34364`), a **4.33×** gap. Using the only Lean-formalized threshold therefore misclassifies the optimum near the boundary.
4. **Erratum confirmed (`COUNTEREXAMPLE` to old printed display).** At `a=0`, the old boundary constant is `K0+10K1`, not `K0+6K1` (`checks.py` exact arithmetic; Lean `old_boundary_a0`). At `a=1/2` it is `K0+18K1`; threshold row `K1=1/8,n0=2` gives `0.5 e^{-5/4}=0.1432523984` (not `0.1836`). report's 9-row old/new table (including the `K1=1,n0=2` row `old ϖ=1.857378478e-4` vs `new ϖ=0.075739334826928`, ratio `407.78×`) is reproduced independently.
5. **Seam correction is strictly positive for every real `n` (`PROVED`).** `T_full − 16R_cut = 72n^2−200n+143 = 72(n−25/18)^2+37/9 ≥ 37/9 > 0`, so the exact fixed-cube row sum strictly exceeds the 16-fold per-offset sum at every `n`; values `T_full(2,4,6,8,10)=(47,1535,7439,20831,44783)`, `R_cut(2,4,6,8,10,12)=(1,65,369,1105,2465,4641)`, and the rejected raw-union polynomial gives `(81,2145,10545,29889)`. Lean needs `n>0` for the geometric reading; the rational inequality holds for all `n`.
6. **Scope:** pure rational/algebraic consumer cores and verification artifacts. No actual-Wilson estimate, no mass gap, no existence proof; all measure-side `(H1)/(H2)/(M1)-(M4)` inputs remain `OPEN`. No top-tier/Clay claim.

---

## 1. Lean formalization (`PROVED` in Lean 4)

Toolchain: Lean `4.37.0-rc2` at `~/.elan/toolchains/leanprover--lean4---v4.37.0-rc2/bin/lean`; imports only `Init`; no Mathlib. Build/audit commands (logs `build_core.log`, `build_seam.log`, `axiom_audit.log`):
```sh
cd the working archive
LEAN_PATH=../build "$LEAN" -o ../build/YM/W38_382/Core.olean YM/W38_382/Core.lean
LEAN_PATH=../build "$LEAN" -o ../build/YM/W38_382/Seam.olean YM/W38_382/Seam.lean
LEAN_PATH=../build "$LEAN" YM/W38_382/AxiomAudit.lean > ../axiom_audit.log
```
`build_core.log`/`build_seam.log` end at exit 0 (only benign unused-variable linter hints); `axiom_audit.log` has 37 lines all of the standard form `[...] = [propext, Classical.choice, Quot.sound]`.

### 1.1 `Core.lean` (namespace `YM.W38_382`, 24 theorems)

Definitions: `Kinf K0 K1 u0 m = K0 + K1 + K1*u0/m`; `CBstar = (1+K0/n)*(1+((u0+m)/m)*K1/(n-K1))`; `CBlean = 1+(K0+2K1+4(u0+m)K1/m)/n`; `dNum n0 K1 u0 m = 2*K1*u0*(u0+m) − n0*m^2`; `K1star4 = n0*(1−a)^2/(4*(1+a))`; `K1starOld = n0*(1−a)^2/(16*(1+a))`; `oldK = K0+2K1+4*(u0+m)*K1/m`.

| Theorem | Exact content |
|---|---|
| `Kinf_eq_ratio` | `m≠0 ⇒ Kinf = K0 + ((u0+m)/m)*K1` |
| `CBstar_n_minus_one_eq` | `n,m,n−K1≠0 ⇒ n*(CBstar−1) = Kinf + ((u0+m)/m)*(K0+K1)*K1/(n−K1)` |
| `Kinf_at_boundary` | `1−a≠0 ⇒ Kinf K0 K1 (1+a) (1−a) = K0 + 2K1/(1−a)` |
| `stationary_iff` | `n0,m≠0 ⇒ dNum = 0 ↔ m^2 = (2*K1*u0/n0)*(u0+m)` |
| `threshold_iff` | `n0>0, 1+a>0 ⇒ dNum n0 K1 (1+a) (1−a) ≤ 0 ↔ K1 ≤ K1star4 n0 a` |
| `stationary_unique` | `n0,u0,K1>0`, `m1,m2>0`, both `dNum=0 ⇒ m1=m2` |
| `Kinf_strictAnti` | `K1>0, u0>0, 0<m1<m2 ⇒ Kinf(...,m2) < Kinf(...,m1)` |
| `boundary_dominates` | `n0>0, 0≤a<1, K1≤K1star4 n0 a, 1−a≤m ⇒ dNum n0 K1 (1+a) m ≤ 0` |
| `K1star4_eq_four_mul_old` | `K1star4 n0 a = 4 * K1starOld n0 a` |
| `old_boundary_value` | `1−a≠0 ⇒ oldK K0 K1 (1+a) (1−a) = K0 + 2K1 + 8K1/(1−a)` |
| `old_boundary_a0` | `oldK 0 1 1 1 = 10 ∧ oldK 0 1 1 1 ≠ 6` |
| `example_K1star4` / `example_K1starOld` / `example_threshold_ratio` | `K1star4 2 0 = 1/2`, `K1starOld 2 0 = 1/8`, `1/2 = 4*(1/8)` |
| `example_stationary_rational` / `example_Kinf_rational` | `dNum 2 (9/4) 1 3 = 0`, `Kinf 0 (9/4) 1 3 = 3` |
| `example_deriv_bracket_lo/hi` | `0 < dNum 2 1 1 (3/2)`, `dNum 2 1 1 2 < 0` (φ row bracket `(3/2,2)`) |
| `example_Kinf_at_boundary_K1_half` | `Kinf 0 (1/2) 1 1 = 1` |

Helper lemmas `rat_pow_two`, `rat_div_nonneg`, `rat_div_pos`, `rat_le_div_iff`, `rat_mul_le_mul` are also audited. All proofs are exact `Rat` algebra over `Init`.

### 1.2 `Seam.lean` (namespace `YM.W38_382.Seam`, 13 theorems)

| Theorem | Exact content |
|---|---|
| `Rcut_eq` | `Rcut n = (n−1)^4−(n−2)^4 = 4n^3−18n^2+28n−15` |
| `Tfull_eq_16_Rcut_add` | `Tfull n = 64n^3−216n^2+248n−97 = 16*Rcut n + (72n^2−200n+143)` |
| `correction_square` / `correction_pos` | `72n^2−200n+143 = 72(n−25/18)^2+37/9 > 0` for every `Rat n` |
| `Tfull_gt_16_Rcut` | `16*Rcut n < Tfull n` for every `Rat n` |
| `rawUnion_eq` | `rawUnion n = (2n−1)^4−(2n−4)^4 = 96n^3−360n^2+504n−255` |
| `Tfull_values` / `Rcut_values` | `Tfull 2,4,6,8 = 47,1535,7439,20831`; `Rcut 2,4,6 = 1,65,369` |
| `rawUnion_at2` | `rawUnion 2 = 81 ∧ rawUnion 2 ≠ Tfull 2` |

Four helper lemmas (`rat_pow_two/three/four`, `rat_sq_nonneg`) are also audited. Scope note: Lean certifies the polynomial identities and evaluations; the geometric counting derivation of `Tfull`/`Rcut` is cited from report and earlier working reports, not re-derived here.

---

## 2. Exact-rational reproduction suite (`checks.py`, 60 PASS / 0 FAIL)

Run: `cd the working archive && python3 checks.py > checks.log`. Sections:

- **A (Lean/axiom audit):** file presence; comment/string-aware banned-token scan of `Core.lean`/`Seam.lean` (0 hits for `sorry, admit, axiom, native_decide, unsafe, implemented_by, extern, opaque`); 37 audit lines all standard-axiom only and no `sorryAx`.
- **B (sharp closure):** 200 deterministic `random.Random(382)` rational parameter sets with `n ≥ K0+2K1` verify `n(CB*−1)=K_inf+r(K0+K1)K1/(n−K1)`, the alternate form `CB*=(1+K0/n)(1+(r−1)K1/n)/(1−K1/n)`, and `CB* ≤ CB_lean`; samples `CB*=3, 9/2, 5/3`, `CB_lean=6`; scalar extremizer `(A,C,D,B_c)=(9/100,1/10,10/9,99/1000)` gives `S=81/1000, κ=1/10, β0=11/10, β=11/9, δ^2=11/90`, Gram PSD holds exactly at `C_B*=77/60` and fails at `77/60−1/1000`.
- **C (sharp optimizer):** threshold equivalence and boundary dominance grids; exact 4× relation; stationarity equivalence grid; unique rational stationary example `(n0,K1,u0,m)=(2,9/4,1,3)`, `Kinf=3`; strict monotonicity grid; boundary formulas `K0+2K1/(1−a)` and `K0+2K1+8K1/(1−a)`; old erratum at `a=0` (`10≠6`) and `a=1/2` (`18`); gap ratio `625/256`.
- **D (report table replay, Decimal 60 digits):** threshold row `ϖ=e^{-1}/2=0.183939720585721`; old threshold row `ϖ=0.1432523984`; φ row `m=φ,u=φ^2,K∞=φ,ϖ=0.075739334826928`; old row `m=2+2√2,u=3+2√2,K=4+2√2,ϖ=1.857378478e-4`, ratio `407.7754519`; all 9 `old_vs_new.csv` rows reproduced to displayed precision; and the `/16`-vs-`/4` regime gap at `K1=3/16`: old interior vs new boundary (`m=1,u=2,K∞=3/8`), `ϖ_new=0.34364464 > ϖ_old=0.079281646`.
- **E (seams):** all polynomial identities, values, positivity of the correction `72n^2−200n+143`, raw-union countervalues; matches report / report.
- **F-G (report spot arithmetic):** Wilson `V_2` values `R^(2)/n'^3 = 25/28,113/120,481/496,8065/8128,130561/130816`; dense RP Gaussian `3M(N−V)/(3N−V)=720/47` at `N=16,V=1,M=16`; `2/137<3/200`, `q_*=3416/3425<1`, `2/2055=(2/137)/15`; β^16 coefficient `−3427667/11415217766400` gcd 1; toy 2D torus identity arithmetic.

---

## 3. Statement-fidelity / red-team findings

1. **Public Lean coverage gap (`PROVED` statement about the public tree; filled here).** `the public repository/lean/YM/W37_377/Core.lean` defines `K1star` with denominator `16(1+a)` (old report optimizer) and has no `/4` sharp closure. Our `YM.W38_382.Core` is the kernel-checked sharp `/4` counterpart and proves `K1star4 = 4*K1starOld`. Report consumers should cite `W38_382` for the sharp `/4` optimizer and `W37_377` only for the old `/16` bound.
2. **Explicit regime misclassification (`COUNTEREXAMPLE` to using the old threshold as sharp).** At `n0=2,a=0,K1=3/16`, `K1 > K1starOld=1/8` but `K1 < K1star4=1/2`; old optimizer predicts interior (`m≈1.366`) and `ϖ_old≈0.07928`; sharp optimizer is boundary (`m=1,u=2,K∞=3/8`) with `ϖ_new≈0.34364` (`4.33×`). Both are correct for their own proof bounds; only the sharp threshold decides the actual leading objective of report §3.
3. **Erratum is genuine arithmetic, not wording (`COUNTEREXAMPLE`).** report's printed `K0+6K1` at `a=0` evaluates the old `K(m)` formula to `10` at `(K0,K1)=(0,1)`, so the printed value is false; report's `K0+10K1` and `K0+18K1` are confirmed exactly.
4. **Caution on seam interpretation.** `Tfull` and `Rcut` are exact polynomials under the report closed-link/fixed-cube convention; they are not interchangeable with raw union counts (`81` vs `47` at `n=2`) and the correction `Tfull−16Rcut` is strictly positive, so replacing `Tfull` by `16Rcut` would be a strict undercount; replacing by raw union overcounts. Both conventions are kept separate in `Seam.lean`.
5. **Scope defenses.** No Lean theorem here asserts any measure-side inequality; `CBstar ≤ CBlean` is checked only in exact rational instances in `checks.py` §B (not formalized as a Lean theorem), and all numerical tables are marked `NUMERICAL`. The AxiomAudit checks declaration axioms only, not statement adequacy; statement scope is audited here manually against report equations (2.2)-(3.6) and report seam displays.

---

## 4. Credits and files

**Internal sources (read as data; no files copied):** report `REPORT.md`/`checks.py`/`tables/old_vs_new.csv` (sharp closure and `/4` optimizer); report `REPORT.md`/`Core.lean` (old `/16` Lean optimizer, proof style); report `W37_361_REDTEAM_SYNTHESIS.md` and earlier working reports `PUBLIC_REPORT.md` (seam polynomials and report deltas); report `ci_gate.py` (static Lean-gate conventions); public `research/W37_LEAN_GRAM_CORE.md`, `research/SEAM_GRAM_BOUND.md`, `research/ALL_N_CLOSURE_B_TRADEOFF.md`. No external code used; no unlicensed material copied.

**Artifacts in `the working archive`:** `REPORT.md`; `lean/YM/W38_382/Core.lean`, `Seam.lean`, `AxiomAudit.lean`; `build/YM/W38_382/*.olean`; `build_core.log`, `build_seam.log`, `axiom_audit.log`; `checks.py`, `checks.log` (60/0).

**Final labels:** `PROVED` (Lean kernel + axiom audit: 37 declarations; exact rational identities and closure/optimizer/seam algebra; 60/0 checks), `NUMERICAL` (Decimal table replay and golden/φ values), `COUNTEREXAMPLE` (old `/16` regime misclassification at `K1=3/16`; printed `K0+6K1≠10` erratum), `OPEN` (all actual 4D SU(2) Wilson measure inputs; geometric re-derivation of seam polynomials beyond cited convention).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
