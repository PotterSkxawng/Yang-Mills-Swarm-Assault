# Exact character-norm constants, weight thresholds, and counterexample certificates for all nonabelian finite subgroups of SU(2)

**Integrator card**

- **Exact claims/labels:** (1) `PROVED` (finite exact algebra): the weighted character-basis operator constant on a finite group `G` is the finite maximum of the convex objective `Φ_w(x)=Σ_{ρ≠1} w_ρ |(1/|G|)Σ_j n_j x_j \barχ_ρ(C_j)|` over the `2^k` cube vertices `x∈{±1}^k`, valid for complex characters without a reality assumption; the mean-zero sharp constant `M_G` is the exact maximum over the enumerated vertices of the polytope `P={x∈[−1,1]^k : Σ_j n_j x_j=0}`. (2) `PROVED` (certified exact table): for all eight nonabelian finite subgroups of `SU(2)` of order at most 120 - binary dihedral `Dic_2=Q8, Dic_3, Dic_4, Dic_5, Dic_6` and binary polyhedral `2T, 2O, 2I` - exact algebraic values of `C_G(1)`, `M_G`, `c*=1/C_G(1)`, certified brackets for the corrected same-budget threshold `c*_RT=1/(Ω C_G(1))`, the normalized-uniform contraction bound `Ω² C_norm²<1`, and the `1/d` weight-profile constant `C_{1/d}`; every group has `C_G(1)²<m−1` strictly (Cauchy-Schwarz `√(m−1)` not sharp) and passes the normalized-uniform same-budget criterion `Ω C_norm<1`. (3) `COUNTEREXAMPLE` (finite-group single-site class-function model class, exact rational certificates): for every one of the eight groups, explicit mean-zero `φ∈{−1,0,1}^k` with `‖φ‖_{CF,1}≥3/2` gives failure of unweighted `(UCA*) ⇒ (CF)_SN` already at `a=1, θ*=1/4, ε=1/11` via `27/100 > 5/27 > 1/(2e)`; separately, an adapted-reference construction at `c*=1/C_G(1)` with `η=919/10000` certifies failure of same-budget transfer at every published `c*`, consistent with the exact criterion `Ω C_G(w)≤1` and `c*_RT=c*/Ω`. (4) `PROVED` exact dual/primal equality on the five groups with real-valued characters (`Dic_2, Dic_4, Dic_6, 2O, 2I`); for the three complex-character cases (`Dic_3, Dic_5, 2T`) the sign-only dual formula is not valid and the primal cube formula is used.
- **Scope:** finite-group single-site class-function model class (conjugacy-invariant densities on finite subgroups of `SU(2)`); all algebraic equalities/inequalities are exact. No actual 4D `SU(2)` Wilson estimate, no lattice spin-network theorem, and no `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, mass gap, or Clay statement is proved or refuted; those remain `OPEN`. No recoupling-positivity theorem is claimed here.
- **Constants:** `Ω=atanh(1/(4e))/(1/(4e))` with certified rational bracket `100283/100000<Ω_lo<Ω_hi<100284/100000` (value `1.002833881185041...`); `C_G(1)` and `M_G` as in Table 1; `c*_RT` brackets as in Table 1; `e/11<1/4`, `e·(919/10000)<1/4`, `log(6/5)>9/50`, `27/100>5/27>1/(2e)`, `4 e_lo(η+η³/3)>1` with `η=919/10000`; all eight values `Ω² C_norm²≤0.950955<1`.
- **Files:** `checks.py` (pure Python 3 standard library, deterministic, no file reads, no network), `checks.log` (`SUMMARY: PASS=175 FAIL=0`, exit 0), `CLAIM.md`, `REPORT.md`.
- **One-line public summary:** Exact algebraic enumeration on all nonabelian finite subgroups of `SU(2)` certifies sharp weighted character-norm constants, corrected same-budget weight thresholds, and exact rational `(UCA*) ⇏ (CF)_SN` counterexample certificates for all eight groups.
- **Opening exploited:** the exact finite-group vertex formula and sharp `Q8` constants (`C=7/4`, mean-zero `M=3/2`, 18-vertex polytope), the weighted character-norm contraction theorem, the corrected log-factor criterion `Ω C_G(w)≤1` with `c*_RT=1/(Ω C_G(1))` and adapted-reference sharpness construction, and an unreported prior finite-subgroup draft with mixed check logs whose headline values are independently re-derived here.
- **Ledger item moved:** Campaign C10 finite-model L5 (nonabelian character-basis weight thresholds and exact norm contraction) is extended from the six small groups `Q8, D4, S3, Z3, Z4, Z2` to all nonabelian finite subgroups of `SU(2)` (`Dic_2..Dic_6, 2T, 2O, 2I`) with exact algebraic values and certificates, feeding C10-L1 (weighted spin-network norms and `Q8`/`SU(2)`-subgroup counterexample certification). Actual-Wilson C10-L1/L5 remain `OPEN`.

---

## 1. Definitions and exact formulas

Let `G` be a finite group of order `N` with conjugacy classes `C_1,...,C_k` of sizes `n_j`, and irreps `ρ=1,...,m` (trivial `ρ=1`) with characters `χ_ρ`. Write character values on class representatives as `χ_ρ(C_j)`. A real class function `f` is a vector `x=(x_1,...,x_k)` of class values `x_j=f(C_j)`, with character coefficients

```
a_ρ(x) = (1/N) Σ_j n_j x_j \barχ_ρ(C_j)       (ρ = 1,...,m).
```

For weights `w_ρ≥0` on nontrivial irreps define `Φ_w(x)=Σ_{ρ≠1} w_ρ |a_ρ(x)|`, `C_G(w)=max_{‖f‖∞≤1} Φ_w(f)`, `M_G(w)=max{Φ_w(x): x∈[−1,1]^k, Σ_j n_j x_j=0}`, and `C_G(1)`, `M_G` for unit weights; `‖f‖_{CF,w}=Φ_w(f)`.

**Proposition 1 (primal cube-vertex formula; `PROVED`).** `C_G(w)=max_{x∈{±1}^k} Φ_w(x)`. Each `x↦|a_ρ(x)|` is convex (modulus of a complex-linear functional), so `Φ_w` is convex on the cube `[−1,1]^k`; a convex function attains its maximum at a vertex, and every vertex is admissible. No reality hypothesis on `χ_ρ` is needed.

**Proposition 2 (mean-zero polytope; `PROVED`).** `M_G(w)=max_{x∈Vert(P)} Φ_w(x)` for `P={x∈[−1,1]^k: Σ_j n_j x_j=0}`. Its vertices are exactly the mean-zero sign vectors `x∈{±1}^k`, plus, for each free coordinate `j`, the points with `x_i∈{±1}` for `i≠j` and `x_j=−(Σ_{i≠j} n_i x_i)/n_j` lying in `[−1,1]`. Every vertex has at least `k−1` active cube facets (the hyperplane equality is always active), so this enumeration is complete. For `Q8` it gives exactly `18` vertices and `M=3/2`, attaining the mean-zero sharp value `3/2`.

**Dual sign-vertex formula (real-character case only).** If all `χ_ρ` are real-valued, then `Φ_w(x)=max_{s∈{±1}^{m−1}} Σ_{ρ≠1} s_ρ w_ρ a_ρ(x)` and `sup_{|x_j|≤1} (1/N)Σ_j n_j x_j h_s(C_j)=(1/N)Σ_j n_j |h_s(C_j)|` with `h_s=Σ_{ρ≠1}s_ρ w_ρ χ_ρ`; hence `C_G(w)=max_{s∈{±1}^{m−1}} (1/N)Σ_j n_j |h_s(C_j)|`. With complex characters the supremum requires phases, not signs; the sign-only formula can overestimate and is not used for `Dic_3, Dic_5, 2T`.

## 2. Exact arithmetic and certified computation

All checks are performed exactly; floats appear only in printed narrative columns, never in a PASS/FAIL comparison.

- Character values are represented exactly in `Q(√2)`, `Q(√3)`, `Q(√5)` (pairs `a+b√d` with exact sign via `a²` versus `b²d`), `Q(ω)` (`ω²+ω+1=0`), and `Q(i)`. Composition-field orthogonality for the mixed-field group `Dic_5` uses the complexification `(a+b i)` with `a,b∈Q(√5)`.
- Absolute values and sums of absolute values live in the exact square-root vector space `Rad` of finite sums `Σ_s c_s√s` over distinct squarefree integers `s` (closed under multiplication via `√s√t=r√(st)`). Equality is normal-form equality (linear independence of distinct squarefree roots); sign/order is decided by refining rational interval enclosures until the interval excludes zero, which terminates for every nonzero element.
- `Dic_n` (`n=2..6`) are constructed from the presentation `⟨a,x | a^{2n}=1, x²=a^n, xax^{-1}=a^{-1}⟩`: identity, unique inverses and associativity are checked on all triples; conjugacy classes are computed by conjugation; characters are evaluated on class representatives. `2T`, `2O`, `2I` use the standard exact character tables of orders `24, 48, 120`; all `m²` character orthonormality relations, class-size sums and degree-square sums are checked exactly.
- Rational bounds for `e` come from the Taylor series at `N=20` with the exact tail bound `1/(20!·20)`; `log(6/5)>1/5−1/50=9/50` from the alternating logarithm series; `Ω=atanh(1/(4e))/(1/(4e))` from its monotone positive series `Σ x^{2k}/(2k+1)` at certified rational endpoints `x=1/(4e_lo),1/(4e_hi)` with exact geometric tail. The certified bracket contains `Ω≈1.002833881185041`.

## 3. Certified exact table

Class orders in `checks.py`: `Dic_n` classes from conjugation on elements `(k,m)` as constructed; `2T`, `2O`, `2I` class sizes as listed below. `m` is the number of irreps; `k` the number of classes. `C_norm=C_G(1)/√(m−1)` is the constant for normalized uniform weights `w_ρ=(m−1)^{-1/2}`; `C_{1/d}` uses weights `w_ρ=1/d_ρ` on nontrivial irreps. All exact entries below equal the corresponding PASS assertions in `checks.log`.

| Group | `|G|` | `k` | `m` | `C_G(1)` | `M_G` | `c*=1/C_G(1)` | `c*_RT=1/(Ω C_G(1))` bracket | `Ω² C_norm²` upper | `C_{1/d}` |
|---|---:|---:|---:|---|---|---|---:|---:|---|
| `Dic_2=Q8` | 8 | 5 | 5 | `7/4` | `3/2` | `4/7` | `[0.569813787, 0.569813787]` | `0.769971` | `3/2` |
| `Dic_3` | 12 | 6 | 6 | `1+√10/3` | `1+2√2/3` | `3√10−9` | `[0.485457252, 0.485457252]` | `0.848649` | `2/3+√10/3` |
| `Dic_4` | 16 | 7 | 7 | `3/2+√2/2` | `3/2+√2/2` | `(6−2√2)/7` | `[0.451801488, 0.451801488]` | `0.816495` | `7/4` |
| `Dic_5` | 20 | 8 | 8 | `3/2+2√5/5` | `2/5+2√5/5+√26/5` | `(30−8√5)/29` | `[0.416456233, 0.416456233]` | `0.823689` | `3/10+√5/5+√29/5` |
| `Dic_6` | 24 | 9 | 9 | `31/12` | `5/2` | `12/31` | `[0.386002888, 0.386002888]` | `0.838936` | `11/6` |
| `2T` | 24 | 7 | 7 | `3/2+√7/3` | `2/3+√3/2+√19/6` | `(54−12√7)/53` | `[0.418643506, 0.418643506]` | `0.950955` | `1/2+2√3/3` |
| `2O` | 48 | 8 | 8 | `5/2` | `5/3+√2/2` | `2/5` | `[0.398869651, 0.398869651]` | `0.897925` | `23/24+√2/4` |
| `2I` | 120 | 9 | 9 | `27/10` | `13/5` | `10/27` | `[0.369323751, 0.369323751]` | `0.916422` | `9/10` |

*Table 1. Exact finite-subgroup constants (`PROVED`, finite exact). Numeric brackets are certified rational intervals from `checks.py`; `Ω² C_norm²` is an exact upper bound (`<1` proves `Ω C_norm<1`).*

Structural checks (all exact): `C_G(1)²<m−1` for every row (strict non-sharpness of Hilbert-Schmidt: `49/16<4`, `(1+√10/3)²<5`, `(3/2+√2/2)²<6`, `(3/2+2√5/5)²<7`, `(31/12)²<8`, `(3/2+√7/3)²<6`, `25/4<7`, `729/100<8`); `M_G≤C_G(1)` with equality only at `Dic_4`; `M_G≥3/2` for all eight; `c*·C_G(1)=1` exactly; `Ω² C_norm²<1` for all eight, so normalized uniform weights pass the same-budget transfer criterion for every nonabelian finite subgroup tested (contrast the abelian `Z2` boundary failure in prior work). For the `1/d` profile, `C_{1/d}²≤Σ_{ρ≠1}1/d_ρ²` holds with ratios `C_{1/d}/√(Σw²)` in `[0.832, 0.978]`; all exact comparisons pass in `checks.log`. Exact dual sign-vertex computation is additionally equal to the primal maximum for the five real-character groups `Dic_2, Dic_4, Dic_6, 2O, 2I` (values `7/4`, `3/2+√2/2`, `31/12`, `5/2`, `27/10`).

**Table 2. Mean-zero idempotent-square witnesses (`PROVED` finite exact).** Each `φ` below has mean zero (`Σ_j n_j φ_j=0`), entries in `{−1,0,1}`, `‖φ‖∞=1`, and exact unweighted character norm as listed; hence `φ^{2r+1}=φ` pointwise.

| Group | class vector `φ` | `‖φ‖_{CF,1}` |
|---|---|---:|
| `Dic_2=Q8` | `(-1,-1,1,0,1)` | `3/2` |
| `Dic_3` | `(-1,-1,1,1,-1,1)` | `2/3+√10/3` |
| `Dic_4` | `(-1,-1,-1,0,1,0,1)` | `7/4` |
| `Dic_5` | `(-1,-1,-1,-1,1,0,0,1)` | `1/2+2√5/5+√34/10` |
| `Dic_6` | `(-1,-1,-1,-1,-1,1,1,0,1)` | `3/2+√3/3` |
| `2T` | `(-1,-1,-1,-1,1,1,1)` | `1+2√3/3` |
| `2O` | `(-1,-1,-1,-1,0,1,1,1)` | `2` |
| `2I` | `(-1,-1,-1,0,1,-1,0,1,1)` | `31/15` |

## 4. Thresholds and exact counterexample certificates

Set `a=1`, `θ*=1/4=a/4`, `ε=1/11`, `η=919/10000`, and reference `g=1` unless stated. Certified rational bounds: `e_lo=Σ_{n=0}^{20}1/n! < e < e_lo+1/(20!·20)=e_hi`, with `2.7<e_lo<e_hi<2.72`; `log(6/5)>9/50`; `27/100>5/27>1/(2e_lo)>1/(2e)` (since `e>27/10`); `e/11<1/4`; `e·(919/10000)<1/4`; `4 e_lo(η+η³/3)>1`.

**(A) Unweighted `(UCA*) ⇏ (CF)_SN` for every group (`COUNTEREXAMPLE`, finite-group model class).** Fix a group and its witness `φ` from Table 2. Set `f_±=1±εφ` with `ε=1/11`. Since `mean φ=0` and `‖φ‖∞=1`, both `f_±` are strictly positive normalized densities (`f_±≥10/11`); the common activity `w_±=±εφ` has `sup|w_±|=1/11`. The KP clause of `(UCA*)` holds: `e^a sup|w_±| = e/11 < 1/4 = θ*`. Because `φ∈{−1,0,1}` so `φ²` is idempotent and `φ^{2r+1}=φ`,

```
W_+ - W_- = -log((1+εφ)/(1-εφ)) = -2 atanh(ε) φ = -log(6/5) φ     exactly.
```

Hence `‖W_+−W_-‖_{CF,1} = log(6/5)‖φ‖_{CF,1} ≥ (9/50)(3/2)=27/100`. On the other hand, if unweighted `(CF)_SN` held for both parities for any fixed positive normalized reference and any `a>0, θ_0+θ_W≤θ*≤a/4`, then `‖W_±‖_{CF,1}≤e^{-a}θ_W` and the triangle inequality give

```
‖W_+−W_-‖_{CF,1} ≤ 2e^{-a}θ_W ≤ (a/2)e^{-a} ≤ 1/(2e) < 5/27 < 27/100,
```

a contradiction. This is the exact `Q8` certificate of prior work extended uniformly to all eight groups.

**(B) Same-budget failure at the published uniform threshold `c*=1/C_G(1)` (`COUNTEREXAMPLE`, finite-group model class).** Let `x_C∈{±1}^k` be the exact primal maximizer with `Φ_1(x_C)=C_G(1)`, and let `p_±` be the probability (under uniform measure on `G`) of the classes where `x_C=±1`; both are positive (a constant sign vector has `Φ_1=0`). Define the positive rational class function (adapted reference) by `g_j=1/(2p_+)` where `x_C,j=+1` and `g_j=1/(2p_-)` where `x_C,j=-1`. Then `mean(g)=1`, `mean(g x_C)=0`, `g>0`. Put `f_±=g(1±η x_C)` with `η=919/10000`. Both `f_±` are positive normalized densities; the activity `w_±=f_±/g−1=±η x_C` satisfies `sup|w_±|=η` and `eη<1/4`, so the KP clause holds. Again `x_C²=1` pointwise gives `W_+−W_-=−2 atanh(η)x_C` exactly. For uniform weights `w_ρ=c*` on all nontrivial irreps, `c*·Φ_1(x_C)=c*C_G(1)=1` exactly, so

```
‖W_+−W_-‖_{CF,c*} = 2 atanh(η) · c* · Φ_1(x_C) = 2 atanh(η)
                   > 2(η+η³/3)=0.184317... > 1/(2e)=0.183939...,
```

using `atanh(η)>η+η³/3` and the exact check `4 e_lo(η+η³/3)>1`. But same-budget `(CF)_SN` for both parities would force `‖W_+−W_-‖_{CF,c*}≤1/(2e)` by the same upper bound as in (A). Contradiction. Thus at `c*=1/C_G(1)` same-budget transfer fails for every one of the eight groups (indeed `Ω C_G(c*)=Ω>1`); the exact same-budget uniform threshold is `c*_RT=c*/Ω`, with certified brackets in Table 1. All eight normalized-uniform cases satisfy `Ω C_norm<1` and therefore are safe.

**Why the two thresholds differ.** Writing `ε=e^{-a}θ_W≤max_{a>0}(a/4)e^{-a}=1/(4e)=ε_0` and `Ω=atanh(ε_0)/ε_0`, convexity of `Φ_w` on the box of class values of `W=−log(1+w)` gives `e^a‖W‖_{CF,w}≤Ω C_G(w)θ_W`; hence `Ω C_G(w)≤1` is sufficient, and the adapted-reference counterexample above with `η↑ε_0` (or exactly at `c*` via `Ω>1`) is sharp. Table 1 records `c*` (threshold for `C_G(1)≤1` in unweighted normalized form) and `c*_RT` (threshold for same-budget `(UCA*)⇒(CF)_SN`), and confirms `c*_RT<c*` in every row.

## 5. Checks, reconciliation, and scope

- Reproduce: `python3 checks.py > checks.log` (from the report directory); pure Python 3 standard library, deterministic, no file reads, no network. Final log: `SUMMARY: PASS=175 FAIL=0`, exit 0. Sections: exact algebra self-tests; certified `e`, `log(6/5)` and `Ω` brackets; per-group exact character-table verification (class sum, degree-square sum, all orthonormality relations), primal and dual norm computations, mean-zero polytope enumeration (`18, 38, 86, 174, 374, 104, 228, 488` vertices respectively), threshold brackets, `1/d` profile, witness and certificates A/B.
- **Reconciliation with the unreported prior finite-subgroup draft.** Every headline constant in that draft's partial log is independently reproduced exactly: all eight `C_G(1)` and all eight `M_G` values in Table 1 match exactly. The draft's `166 PASS / 7 FAIL` state is superseded: its seven failing assertions do not reproduce here - exact dual sign-vertex equality holds for all five real-character groups (`Dic_2, Dic_4, Dic_6, 2O, 2I`) by exact arithmetic, the rational lower-bound certificate `27/100>5/27>1/(2e)` passes for all eight groups, and the draft's unused `π`-sanity assertion has no counterpart here (no `π` appears in any proof). No headline constant or threshold changes; this report avoids the invalid sign-only dual formula for the three complex-character groups `Dic_3, Dic_5, 2T` and uses the exact primal cube formula there.
- **Consumer bridge and scope guard.** The table supplies exact model-class constants for weighted character-norm contraction on finite subgroups of `SU(2)` and exact counterexample certificates for the unweighted formulation. It does not close any actual-Wilson target: `(CF)_SN`, `(UCA*)`, `(CB0)/(CB1)`, `E`, the mass gap, and lattice spin-network positivity/sign statements for the actual 4D `SU(2)` Wilson theory remain `OPEN`; the safe chain remains `(REF)_KP + weighted (CF)_SN ⇒ (UCA*) ⇒ E`, conditional on the missing actual-Wilson weighted cumulant estimate and fixed reference.

**Final labels.** Propositions 1-2, exact table entries, brackets, structural inequalities, witness norms, and rational certificates: `PROVED` (finite exact arithmetic). Unweighted `(UCA*)⇏(CF)_SN` and same-budget `c*` failures: `COUNTEREXAMPLE` in the finite-group single-site class-function model class only. Actual 4D `SU(2)` Wilson targets: `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
