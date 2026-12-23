# report - F1 formalization and reproducibility: Lean 4 rational core for the zero-free → B°/tuned-box multiplicity gap

**Slot:** report (Campaign C05, role F1 Formalization/Reproducibility 1) · **Wave:** report · **Date:** 2026-12-23
**Files (slot-local):** `REPORT.md`; `lean/YM/W38_083/Core.lean` (24 kernel-checked theorems); `lean/YM/W38_083/AxiomAudit.lean`; `compile_core.log`; `axiom_audit.log`; `checks.py` → `checks.log` (87 PASS / 0 FAIL) and `checks_run.log`; build sandbox `lean/build/YM/W38_083/Core.olean`.
**Labels (strict):** `PROVED` (Lean 4 kernel-checked exact rational algebra, or exact rational identity in `checks.py`), `CERTIFIED COMPUTATION` (exact `fractions.Fraction` interval enclosures with explicit series remainders), `COUNTEREXAMPLE` (abstract finite-state equal-multiplicity PF families; not Wilson), `OPEN` (actual 4D SU(2) Wilson `B°`/`(B_tun)`, `(P)`, `tau*m_phys`, mass gap, Clay).

---

## 0. Verdict at a glance

1. **Kernel-checked Lean 4 core (`PROVED`, 24 theorems, standard axioms only).** `Core.lean` imports only `Init` (no Mathlib), contains no `sorry`/`admit`/`axiom` declaration/`native_decide`, and compiles under Lean `4.37.0-rc2` (`exit_core=0`). `AxiomAudit.lean` compiles (`exit_audit=0`) and every audited theorem depends only on `[propext, Classical.choice, Quot.sound]` (one definitional theorem `two_state_iff` uses no axioms). The formalized rational/finite core covers: the sharp finite-multiplicity threshold `m q ≤ δ` and its equal-spectrum witness/optimality; the fixed-`ε` refutation of the naive edge criterion; the exact deficit/effective-multiplicity identity; the exact trace formula `Tr T_3(r)^N = 1 + 2 r^N` for the equal-multiplicity symmetric stochastic 3-state matrix; the negative-eigenvalue 2×2 positivity certificate; the v4/Smith `Lemma 35` rational endpoint; and the geometric-tail/adaptive-truncation consumption interface (C06 bridge).
2. **Certified constants by exact rational series (`CERTIFIED COMPUTATION`, 76-90 digit enclosures).** With exact `c=1/8192`, `r:=8192(e^c−1)=Σ_{j≥0} c^j/(j+1)!`, `δ=cr` and `a_*=13 log 2 − log r`, exact `Fraction` Taylor/atanh intervals give
   `δ ∈ [1.220777633837710765035197...×10⁻⁴]` (width `1.2×10⁻⁷⁶`),
   `a_* ∈ [9.01085231150215730609079738967...]` (width `9.5×10⁻⁷³`),
   `13 log 2 − a_* = log(8192δ) ∈ [6.1035777131716333...×10⁻⁵]`,
   and `log(1+δ)` contains exact `c=1/8192` (width `~1e−76`). All comparisons are exact rational outward intervals; decimals above are display only.
3. **Inherited-constant audit, new erratum.** The stale print `a_*=9.010852311503` (12 dp) is outside our certified interval (off by `8.4×10⁻¹³`), confirming the erratum already flagged by the E-team. **New:** the value `δ = 1.220777633836878×10⁻⁴` printed in the headline of report and in the §0 verdict line of report is **wrong** at the 12th significant digit; the correct value is `δ = 1.220777633837710765035...×10⁻⁴` (the §1.2 table of report already has the correct value). The wrong print is rejected by our certified `δ` interval. All threshold comparisons in the corpus have margins `≫10⁻¹²`, so no conclusion changes.
4. **Reproducible pure-stdlib certificate: `python3 checks.py` → `87 PASS / 0 FAIL`, exit 0.** Checks include exact rational constants, exact rational matrix powers for `d=2,3,4,5,10`, fixed-`ε` counterexample instances, sharp boundary pass/fail pairs, the negative-eigenvalue matrix, the C06 geometric majorant sample (`N=22, β=10, q=5/24`: finite weighted sum `604.46270834 =` polynomial majorant), and a source/axiom/place-holder audit of the Lean files.
5. **Scope/statement fidelity.** Everything formalized is exact rational algebra or finite-dimensional spectral algebra. `B_holds δ S` is the log-free rational form of `X ≤ c` (`S ≤ e^c−1 = δ`); the equality of `δ` with `e^{1/8192}−1` is certified in Python (exact rational series), not in Lean's `Real` theory. No actual 4D SU(2) Wilson statement is proved/refuted; actual Wilson `B°`/`(B_tun)`, `(P)`, `tau*m_phys`, and the mass gap remain `OPEN`. No top-tier/a candidate result or Clay claim is made.

---

## 1. Lean 4 formalized core (`PROVED`, kernel-checked)

Toolchain/sandbox (direct binary, no Mathlib):

```sh
TOOL=<lean4.37.0-rc2>/bin
cd lean
LEAN_PATH=. "$TOOL/lean" -o build/YM/W38_083/Core.olean YM/W38_083/Core.lean   # exit_core=0
LEAN_PATH=build "$TOOL/lean" YM/W38_083/AxiomAudit.lean > ../axiom_audit.log     # exit_audit=0
cd .. && python3 checks.py
```

The exact theorem groups in `lean/YM/W38_083/Core.lean`:

### 1.1 Threshold predicate, finite spectral sums, sharp multiplicity law

- `B_holds (delta S : Rat) : Prop := S ≤ delta` is the log-free form of `B°`.
- `lsum : List Rat → Rat`; `lsum_nonneg`; `lsum_le_length_mul : lsum l ≤ (l.length : Rat) * q` for entries `≤ q`; `lsum_replicate : lsum (replicate m q) = m*q`.
- **`multiplicity_sharp`**:
  `(∀ l, l.length = m → (∀ x∈l, x ≤ q) → B_holds δ (lsum l)) ↔ (m:Rat)*q ≤ δ`.
  Thus for every fixed excited rank `m`, the optimal uniform edge threshold is `d_edge ≥ a_* + log m`; exact equality `m q = δ` passes; the bound is attained by the equal spectrum.
- **`multiplicity_fails`**: `δ < m q → ¬ B_holds δ (lsum (replicate m q))` (explicit counterexample at the sharp boundary).

### 1.2 Fixed-`ε` refutation (log-free rational form)

- **`fixed_eps_refutation`**: for all `δ>0`, `e>1`, `m ∈ Nat` with `e < m`,
  `¬ B_holds δ (m * (δ/e))`.
  Interpretation: the edge weight `q = δ/e` satisfies `−log q = a_* + log e`, i.e. the edge criterion with margin `ε=log e`; yet the equal `m`-state excited sum is `mδ/e > δ`, so `B°` fails. For every fixed `ε>0` choose `m>e^ε`; this is the sharp refutation of any state-count-uniform `a_*+ε` criterion. Special rational instances checked: `(m,e)=(2,3/2)`, `(4,3)`, `(9,8)` (corresponding to `d=m+1=3,5,10`).
- **`two_state_iff`**: `B_holds δ q ↔ q ≤ δ` (for `m=1`, no gap; `ε=0` exact endpoint).

### 1.3 Deficit / effective-multiplicity identity

- **`deficit_identity`**: for `q1 ≠ 0`, `B_holds δ S ↔ q1 * (S/q1) ≤ δ`; with edge weight `q1` and `S = q1 M_eff`, `M_eff=S/q1` is the exact effective multiplicity.
- **`deficit_scaled`**: for `δ>0`, `e>0`, `B_holds δ S ↔ S/(δ/e) ≤ e`. When `q1 = δ/e` (edge exponent `a_*+log e`), `B°` is exactly `M_eff ≤ e`; this is the finite rational core of `d_B = d_edge − log M_eff` and of the tuned-box multiplicity budget `τ m_phys ≥ a_* + log M_eff`.

### 1.4 Equal-multiplicity matrix `T_3(r)` and exact trace formula

- `Vec3`, `mean3 v=(v0+v1+v2)/3`, `T3 r v = r v + (1−r) mean3(v)(1,1,1)` - the symmetric, strictly positive, stochastic matrix `T_3(r)=(1−r)J_3/3+rI_3` (entries `r+(1−r)/3` diagonal, `(1−r)/3` off-diagonal).
- **`mean3_T3`**, **`T3pow_mean`**, **`T3pow_formula`**:
  `T_3(r)^N v` has coordinates `r^N v_i + (1−r^N) mean3(v)`.
- **`traceT3_formula`**: `Tr T_3(r)^N = 1 + 2 r^N`.
- **`traceT3_B_iff`**: `B_holds δ (traceT3 r N − 1) ↔ 2 r^N ≤ δ`; via `r^N=δ/e` and `e<2` this gives the explicit `d=3` fixed-`ε` counterexample for `0<ε<log 2`, and at `e=2` exact boundary `1+2r^N=1+δ`.

### 1.5 Exact inherited identities and negative-eigenvalue certificate

- **`lemma35_exact` / `lemma35_pos`**:
  `2·(1/8192) − 3·(1/8192)^2 − 1/4097 = 4093/274945015808 > 0` (the v4/Smith trace implication `(M°) ⇒ (B°)` endpoint).
- **`negEigMat_sq` / `negEigMat_sq_positive`**: for `T=[[1/10,1],[2,1/10]]`, `T²=[[201/100,1/5],[2/5,201/100]]` entrywise positive (`det T=−199/100<0`, negative subleading eigenvalue; audit of the odd-`N` parity mechanism).

### 1.6 C06 adaptive-truncation bridge

- **`geom_pow`**, **`geomSum_step`**, **`geomSum_mul`**: for `geomSum q J = Σ_{j<J} q^j`, `(1−q) geomSum q J = 1−q^J`.
- **`geomSum_le_inv`**, **`adaptive_geom_tail`**: `0 ≤ q < 1 ⇒ geomSum q J ≤ 1/(1−q)` (scalar core of the geometric tail majorants of report/C06).
- **`truncation_sandwich`**: if `S_trunc − τ ≤ S_true ≤ S_trunc + τ`, then `S_trunc + τ ≤ δ → B_holds δ S_true` and `δ < S_trunc − τ → ¬ B_holds δ S_true`. This is the formalized consumption interface for certified additive character truncation from C06.

### 1.7 Axiom, placeholder, import, and statement-fidelity audit

- Comment-stripped scan of `Core.lean`: 0 hits for `sorry`, `admit`, `native_decide`, `implemented_by`, `extern`; 0 `axiom` declarations; import list = `Init` only.
- `axiom_audit.log`: 24 parsed `#print axioms` lines; all dependency sets are subsets of `{propext, Classical.choice, Quot.sound}`; no `sorryAx`. `two_state_iff` has no axioms; all other 23 have the standard three.
- `compile_core.log`: `exit_core=0`, `exit_audit=0`; no errors, no warnings.
- Statement fidelity: each Lean theorem is a statement about `Rat` lists/vectors/matrices or explicit rational functions and matches the corresponding algebraic claim in the campaign corpus (report/051/054/056 and the report computation/reproducibility packages). The Lean core does **not** assert any real-analytic or Wilson measure statement; the identification `δ=e^{1/8192}−1`, `a_*=log(1/δ)` is certified separately by exact rational series in `checks.py`. `B_holds` is by definition `S ≤ δ`, so no hidden analytic assumption enters any Lean theorem.

---

## 2. Certified rational constants and audit (`CERTIFIED COMPUTATION`)

`checks.py` implements exact `fractions.Fraction` intervals (`Iv`) with outward-rounded arithmetic and explicit positive-series remainder bounds:

- `r = 8192δ = Σ_{j≥0} c^j/(j+1)!` (14 terms + tail bound `t₁₅/(1−c/16)`), `δ = c r`.
- `log 2 = 2 atanh(1/3)` (90 terms), `log r = 2 atanh((r−1)/(r+1))` (16 terms), `a_* = 13 log 2 − log r`.
- `log(1+δ) = 2 atanh(δ/(2+δ))` (16 terms), checked to contain exact `c=1/8192`.

| quantity | certified enclosure (display) | width |
|---|---|---:|
| `δ = e^{1/8192}−1` | `0.000122077763383771076503519670405316965...` | `1.2e−76` |
| `a_* = log(1/δ)` | `9.010852311502157306090797389675917573914...` | `9.5e−73` |
| `13 log 2 − a_* = log(8192δ)` | `0.000061035777131716333220189280377811...` | `9.5e−73` |
| `log(1+δ)` | contains exact `0.0001220703125 = 1/8192` | `~1e−77` |

Audit results:
- **Confirmed erratum (stale `a_*`):** `9.010852311503` ∉ `[a_*]`; correct 12-dp rounding is `9.010852311502`.
- **New erratum (stale `δ`):** `1.220777633836878×10⁻⁴` ∉ `[δ]`; correct is `1.220777633837710765...×10⁻⁴`. Present in the report headline and report §0 verdict line; the report §1.2 table is correct. Difference `8.3×10⁻¹⁷`; all margins are `≫10⁻¹²`, no conclusion changes.
- `13 log 2 > a_*` certified with gap `6.1035777×10⁻⁵ > 0`; `2/8192=1/4096>1/4097` with exact margin `1/16781312`; `Lemma 35` endpoint exact `4093/274945015808>0`.
- Exact rational matrix check: for `d∈{2,3,4,5,10}`, `r∈{1/3,2/5}`, `T_d(r)=(1−r)J_d/d+rI_d` is symmetric, strictly positive, stochastic, `T−rI=(1−r)J_d/d`, and `Tr T_d(r)^N = 1+(d−1)r^N` exactly for `N=1..6` (independent of the Lean `d=3` proof).
- Fixed-`ε` instances: for `(m,e)=(2,3/2),(4,3),(9,8)`, at both certified endpoints of `δ`, `m>e` and `m(δ/e)>δ`; sharp boundary `m(δ/m)=δ` passes for `m=1,2,5,9`; near-boundary above fails.
- Geometric/C06 majorant check: at `N=22`, `β=10`, `q=β/(2(N+2))=5/24`, `A=24`, the exact finite weighted sum `Σ_{j<60}(A+j)² q^{2j}=604.46270834` equals the infinite polynomial majorant `A²/(1−q²)+2Aq²/(1−q²)²+q²(1+q²)/(1−q²)³` to displayed precision (ratio `1.00000000`), verifying the algebra of the report tail majorant independently.

---

## 3. Proofs of the algebraic core (short)

- **Sharp multiplicity bound.** If `0≤x_j≤q` for `j=1..m`, then `Σ x_j≤m q`. If `m q≤δ`, `B°` holds. At `m q=δ` equality holds; if `m q>δ`, the equal list `(q,...,q)` has `Σ=mq>δ` and fails. This proves `multiplicity_sharp` and `multiplicity_fails`; in the Lean proof it is `lsum_le_length_mul` plus `lsum_replicate`.
- **Fixed-`ε` refutation.** Set `q=δ/e`, `e>1`, `m>e`. Then `q` has edge exponent `−log q = a_*+log e`; the equal `m`-state sum is `mδ/e>δ` because `m/e>1`; hence `B°` fails. Rational instance: `d=3,m=2,e=3/2` gives `q=2δ/3`, `2q=4δ/3>δ`.
- **Deficit identity.** `S=q_1·(S/q_1)` identically for `q_1≠0`; hence `B_holds δ S ↔ q_1 M_eff≤δ`; with `q_1=δ/e`, `↔ M_eff≤e`. This is the exact multiplicity gap: the edge exponent must exceed `a_*` by `log M_eff`, not by a uniform `ε`.
- **`T_3(r)` trace.** With `P=J_3/3`, `T_3(r)=r(I−P)+P`, `P²=P`, `P(I−P)=0`; hence `T_3(r)^N=r^N(I−P)+P`, `Tr=2r^N+1`. Lean proves this via the explicit vector map (`T3pow_formula`, `traceT3_formula`), avoiding any matrix library.
- **Geometric tail.** `(1−q)Σ_{j<J}q^j=1−q^J≤1` for `0≤q<1`; divide by `1−q>0` (Lean `geomSum_mul`, `geomSum_le_inv`).

---

## 4. Consumer bridge and campaign integration

- **C05 theorem core:** supplies the kernel-checked rational skeleton behind the campaign's headline exact statements: `B° ⇔ d_B≥a_* ⇔ d_edge≥a_*+log M_eff`; sharp fixed-rank threshold `a_*+log(d−1)`; refutation of fixed-`ε` edge criteria; equal-multiplicity witnesses. Combined with the E2/F2 certified computations (`x_B−a_*=3.0041895...×10⁻⁷` in 2D SU(2), 15-state positive kernel, free scalar gas `ms_*=12.23745...`), this separates exact algebra from model/testbed numerics.
- **C06 bridge:** `truncation_sandwich` and `adaptive_geom_tail` are the formal interface for adding certified truncation error τ to the excited-trace sum: C06 supplies `S_trunc ± τ`, C05 consumes `S_trunc + τ ≤ δ` (pass) or `δ < S_trunc − τ` (fail). The independent `N=22, β=10` majorant check validates the scalar algebra of the report `η_N` majorant; the positivity/`N_pos` certification remains with C06/E-teams.
- **Route map / mass-gap route:** no zero-free-strip hypothesis enters these core statements; the multiplicity gap is a trace/rank/entropy condition. Actual 4D SU(2) Wilson `B°`, `(B_tun)`, `(P)`, `tau*m_phys` and the mass gap remain `OPEN`; no actual-Wilson theorem is claimed.

---

## 5. Exact labels and final summary

- `PROVED`: 24 Lean 4 kernel-checked rational/algebraic theorems (standard axioms only); exact rational identities `lemma35_exact`, geometric-sum identity, explicit `T_3(r)^N` trace formula, finite-multiplicity sharp law, fixed-`ε` rational refutation, deficit identity, truncation sandwich.
- `CERTIFIED COMPUTATION`: exact rational interval enclosures of `δ`, `a_*`, `log(1+δ)`, `log(8192δ)`, exact matrix/identity checks (87 PASS / 0 FAIL in `checks.py`).
- `COUNTEREXAMPLE`: abstract equal-multiplicity finite-state families refuting any state-count-uniform `d_edge≥a_*+ε`; negative-eigenvalue 2×2 parity witness (not Wilson).
- `ERRATUM`: report headline / report §0 verdict print `δ=1.220777633836878×10⁻⁴` is wrong; correct `δ=1.220777633837710765...×10⁻⁴` (report §1.2 table correct). Stale `a_*=9.010852311503` reconfirmed wrong.
- `OPEN`: actual 4D SU(2) Wilson `B°`/`(B_tun)`, `(P)`, `tau*m_phys`, mass gap, Clay.

**Bottom line.** The campaign's rational/finite core is now kernel-checked in Lean 4 (24 theorems, no Mathlib, no placeholders, standard axioms only) and independently certified by exact rational interval arithmetic (`checks.py`, 87 PASS), with the exact multiplicity-gap identity and its C06 truncation interface formalized. Actual 4D SU(2) Wilson remains `OPEN`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
