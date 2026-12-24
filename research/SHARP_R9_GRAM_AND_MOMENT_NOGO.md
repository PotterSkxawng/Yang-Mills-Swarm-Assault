# earlier report - Campaign C25 F1: Lean-certified sharp R9 Gram closure and a transfer-matrix order-2 moment counterexample

**Slot:** earlier report · **Campaign:** C25 (Moonshot: independent proof/refutation from scratch) · **Role:** Formalization/Reproducibility 1 (F1)
**All writes:** `the working archive report/` only; public candidate via `the release process/submit_public.py --wave report --slot earlier report`.
**Labels (exact, stated once):** `PROVED` (Lean 4 kernel-checked rational/finite algebra), `COUNTEREXAMPLE` (abstract order-2 transfer-matrix moment relaxation), `OPEN` (actual 4D SU(2) Wilson and Clay problem). No actual-Wilson estimate is claimed.

---

## 0. Bottom line

1. **Sharp R9/SDPI Gram closure is now machine-checked in Lean 4** (`Sharp.lean`, 661 lines, pure `Init`/`Rat`, imports only `YM.report.SDPIGram`, no Mathlib, no `sorry`, no `axiom`, no `native_decide`). It formalizes the earlier report sharp scalar core that supersedes the public `/16` core:
   - `sharp_scalar_gram_closure`: for scalar `Block2` with `D > 0`, `S > 0`, `Bc ≥ 0` and margins `α ≤ u - m` (`m > 0`), `β0 ≤ 1 + K0/n`, `κ ≤ K1/n`, with **only** `n > K1` (not `n ≥ K0 + 2K1`), Gram PSD holds at
     \[
     C_B^*(n)=\Bigl(1+\frac{K_0}{n}\Bigr)\Bigl(1+\frac{u}{m}\cdot\frac{K_1}{n-K_1}\Bigr).
     \]
   - `CBsharp_sub_one_identity`: `n(C_B^* - 1) = K_0 + r K_1 + r(K_0+K_1)K_1/(n-K_1)` with `r = u/m` (first-order constant `K_∞ = K_0 + rK_1` exact).
   - `CBsharp_le_old`: `C_B^* ≤ C_B^{old} = 1 + (K_0 + 2K_1 + 4(u/m)K_1)/n` for `K_0,K_1 ≥ 0`, `m ≤ u`, `n ≥ K_0 + 2K_1`.
   - `opt_threshold_iff`: at `m = 1 - a`, `u_0 = 1 + a`, the sharp stationary numerator is `≤ 0` iff `K_1 ≤ K_1^* = n_0(1-a)^2/(4(1+a))` (four times the old `/16` value; `K1starSharp_eq_four_mul_old`). `KO_boundary`, `stationary_iff`, `interior_KO` (`2K_∞/n_0 = 2K_0/n_0 + m/u_0` on the stationary locus), and the golden-ratio calibration (`golden_stationary`: `x^2 = x+1 ⇒ K_∞ = x`, `statNum = 0`).
   - `ext_gramPSD_frontier` / `ext_no_below_frontier`: the earlier report rational extremizer `(A,C,D,B_c) = (9/100, 1/10, 10/9, 99/1000)` has `α=1, β_0=11/10, κ=1/10, β=11/9, δ^2=11/90`, meets the sharp closure hypotheses (`u=3, m=2, K0=K1=1, n=10`, `C_B^* = 77/60`), and `gramPSD` holds exactly at `77/60` and fails for every `0 < C_B < 77/60`. The sharp scalar frontier is therefore exact, not slack.
2. **Moonshot no-go (transfer-matrix bootstrap): two spectral moments cannot certify a mass gap.** `moment_family` and `moment_gap_small` machine-check an explicit rational family of probability measures on `[0,1]` with identical first two moments `(1, 1/2, 1/3)` whose spectral gap `δ` is an arbitrary rational in `(0, 1/3)` (and tends to `0`), with a positive atom at `1` and rational weights. Concretely for `δ = 1/10` the measure is
   \[
   \tfrac{4}{33}\,\delta_1+\tfrac{25}{141}\,\delta_{9/10}+\tfrac{1088}{1551}\,\delta_{5/16},
   \]
   with `∫x\,dμ = 1/2`, `∫x^2\,dμ = 1/3`, spectrum `{5/16, 9/10, 1}`, gap `1/10`. The same two moments are also realized by `(1/4)δ_1 + (3/4)δ_{1/3}` (gap `2/3`) and by `(1/4)δ_0 + (3/4)δ_{2/3}` (no atom at `1` at all). Hence no inequality based only on the first two cylinder moments `⟨Ω,TΩ⟩, ⟨Ω,T^2Ω⟩` can lower-bound the spectral gap of a positive self-adjoint contraction; any transfer-matrix bootstrap gap certificate needs higher moments or extra structure (vacuum-weight control, reflection positivity / OS data), and the exact threshold at which it becomes possible is left `OPEN`.
3. **Lean tree audit (`lean_audit.py → lean_audit.log`):** public tree currently has **101** `.lean` files / 30,542 lines (README snapshot said 98 - drift), exactly **3** code `sorry`s (`ChallengeV02/YMChallengeV02.lean:625`, `report/Target.lean:57,75`), zero code `axiom`/`admit`/`native_decide`/`implemented_by`/`unsafe`. Flags: public `earlier report/Core.lean` and `report/SDPIGram.lean` still carry the old `/16` and `4·CA0·K1/m` constants (new `Sharp.lean` supplies the sharp upgrade); 4 of 90 common modules drift in tactic-script code between working `lean/` and `the public repository/lean/` (`report/Constants.lean`, `report/Main.lean`, `report/SplitTheorem.lean`, `report/PinnedBox.lean`); `report/AxiomAudit.lean` has bare `import FluxSplit` / `import PinnedCore`.
4. **Reproducibility:** `checks.py` → `checks.log` = **841 PASS / 0 FAIL** (pure stdlib `Fraction`, deterministic); `run_axiom_audit.py` → `axiom_audit.log` shows every new theorem depends only on `[propext, Classical.choice, Quot.sound]`; `lake env lean` on `Sharp.lean` exits 0.

---

## 1. Why this is the right C25/F1 contribution

Campaign C25 asks for independent attacks from alternate frameworks and for formalization of the campaign's rational/finite core. Two distinct C25 frameworks are represented here:

- **SDPI / Gram-margin route (mass-gap routeI side):** the sharp scalar closure is the finite algebraic consumer that converts `(α, β0, κ)` budgets into a block-averaging Gram constant and a margin-scale optimizer. earlier report proved the arbitrary-Hilbert-block operator lemma `δ² ≤ αβκ`; the public Lean tree had only the older lossy `/16` scalar closure (`report/SDPIGram.conditional_gram_closure`, `earlier report/Core.optK`). This slot produces the kernel-checked upgrade of the *scalar consumer*, including the exact frontier extremizer and the `4×` threshold.
- **Transfer-matrix bootstrap route:** a natural moonshot is to bound the 4D Wilson mass gap from cylinder partition-function moments via positivity. We isolate an exact, fully rational obstruction already at order 2: the truncated moment cone at `(m_1,m_2) = (1/2,1/3)` contains measures with vacuum atom and gap `≤ δ` for every rational `δ ∈ (0,1/3)`, and also a measure with no top atom. This is a decisive counterexample to any order-2-only bootstrap bound, proved from scratch (not cited). It is labelled `COUNTEREXAMPLE` for the abstract moment relaxation; it does not address actual Wilson dynamics.

No result here is an actual 4D SU(2) Wilson theorem. `OPEN` status of Clay is unchanged.

---

## 2. Lean formalization (`Sharp.lean`)

### 2.1 Environment and hygiene

- Toolchain: `leanprover/lean4:v4.37.0-rc2` (pinned `lean/lakefile.toml`).
- `Sharp.lean` imports only `YM.report.SDPIGram` (which imports `Init`); no Mathlib import, no `native_decide`, no `axiom`, no `sorry` (token scan in `lean_audit.log` reports 0 for each).
- Compiled with `cd lean && lake env lean ../the working archive report/Sharp.lean` (exit 0). Axioms printed by `run_axiom_audit.py` for all 21 exported theorems: `[propext, Classical.choice, Quot.sound]` only.

### 2.2 Core statements (exact Lean names)

Let `Block2` be the rational symmetric 2×2 block `[[A,C],[C,D]]` of `YM.report.SDPIGram`, with `S = A - C^2/D`, `α = A/(D S)`, `β0 = Bc/A`, `κ = C^2/(AD)`, `β = Bc/S`, `δ² = Bc C^2/(D^2 S^2)`, and `gramPSD B Bc CA CB` the quadratic-form criterion `PSD2 (A - Bc/CB) C (D - 1/CA)`.

- `CBsharp K0 K1 n u m = (1 + K0/n) * (1 + (u/m)*K1/(n-K1))`.
- `sharp_scalar_gram_closure (hD : 0 < B.D) (hS : 0 < B.S) (hBc : 0 ≤ Bc) (hm : 0 < m) (hu : 0 < u) (hK0 : 0 ≤ K0) (hK1 : 0 ≤ K1) (hn : 0 < n) (hnK1 : K1 < n) (hα : B.alpha ≤ u - m) (hβ0 : B.beta0 Bc ≤ 1 + K0/n) (hκ : B.kappa ≤ K1/n) : B.gramPSD Bc u (CBsharp K0 K1 n u m)`.
  Proof route (all rational, kernel-checked): `gramPSD_iff_margins`; exact scalar identities `β = β0/(1-κ)` and `δ² = αβκ`; `δ²/(u-α) = βκ·α/(u-α) ≤ βκ·(u-m)/m` via `x_div_sub_le`; `β + δ²/(u-α) ≤ β(1+(r-1)κ) ≤ (1+K0/n)(1+(r-1)κ)/(1-K1/n) ≤ CBsharp`; convert back to the scalar margin inequality.
- `CBsharp_sub_one_identity` (formula above), `CBsharp_pos`, `CBsharp_le_old`.
- Optimizer: definitions `KO K0 K1 u0 m = K0 + K1 + K1 u0/m`, `statNum n0 K1 u0 m = 2 K1 u0 (u0+m) - n0 m^2`, `K1starSharp n0 a = n0(1-a)^2/(4(1+a))`; theorems `KO_eq`, `KO_boundary`, `stationary_iff`, `opt_threshold_iff`, `interior_KO`, `example_K1star_sharp : K1starSharp 2 0 = 1/2`, `example_stationary_sharp : statNum 1 (9/8) 1 3 = 0`, `K1starSharp_eq_four_mul_old`, `golden_stationary`.
- Extremizer: `extB = {A := 9/100, C := 1/10, D := 10/9}`, `extBc = 99/1000`; `ext_values` (`α=1`, `β0=11/10`, `κ=1/10`, `β=11/9`, `δ²=11/90`), `ext_gramPSD_frontier` (`gramPSD extB extBc 3 (77/60)`), `ext_no_below_frontier` (`0 < CB < 77/60 ⇒ ¬ gramPSD extB extBc 3 CB`), `ext_CBsharp : CBsharp 1 1 10 3 2 = 77/60`, `ext_meets_sharp_hypotheses`.

**Statement fidelity / scope.** The arbitrary-Hilbert-space operator inequality `δ² ≤ αβκ` of earlier report is *not* formalized here (it is not rational scalar algebra); the module formalizes its exact scalar `Block2` consumer and the optimizer/extremizer arithmetic. Correspondingly `sharp_scalar_gram_closure` is a statement about rational `Block2` blocks, exactly the shape used by `SDPIGram.conditional_gram_closure` and the public Lean consumer chain. It is `PROVED` as a Lean theorem; the Wilson-side inputs `(M1)-(M4)` that would feed it remain `OPEN`.

---

## 3. Transfer-matrix order-2 moment obstruction

### 3.1 Setting

Let `T` be a positive self-adjoint contraction (`0 ≤ T ≤ I`) on a Hilbert space and `Ω` a unit vector; the spectral measure `μ` of `(T,Ω)` is a probability measure on `[0,1]` with `m_k := ⟨Ω, T^k Ω⟩ = ∫ x^k dμ(x)`. If `T` is the (normalized) transfer matrix and `Ω` the vacuum, the atom of `μ` at `1` is the vacuum overlap and the mass gap is `1 - λ_2`, `λ_2` the largest spectral point below `1`. A transfer-matrix bootstrap based on two cylinder partition functions fixes only `(m_1, m_2)`.

### 3.2 Theorem (`moment_family`, `moment_gap_small`) - `PROVED` in Lean; interpretation `COUNTEREXAMPLE`

For every rational `δ` with `0 < δ < 1/3`, define
\[
b(\delta)=\frac{2-5\delta}{6(1-2\delta)},\quad
w_1(\delta)=\frac{1-2\delta}{2(4-7\delta)},\quad
w_2(\delta)=\frac{1}{8-26\delta+24\delta^2},\quad
w_3(\delta)=\frac{6(2-3\delta)(1-2\delta)^2}{(4-7\delta)(4-13\delta+12\delta^2)} .
\]
Then `w_i(δ) > 0`, `Σ w_i = 1`, `0 < b(δ) < 1 - δ < 1`,
\[
w_1+w_2(1-\delta)+w_3 b=\frac12,\qquad
w_1+w_2(1-\delta)^2+w_3 b^2=\frac13,
\]
and `w_1 > 0`. Hence `μ_δ = w_1 δ_1 + w_2 δ_{1-δ} + w_3 δ_{b(δ)}` is a probability measure on `[0,1]` with:
- atom at `1` of weight `w_1(δ) > 0`;
- spectrum `{b(δ), 1-δ, 1}`, spectral gap exactly `δ`;
- first two moments `(1, 1/2, 1/3)`.

Moreover `moment_gap_small` proves: for every rational `ε > 0` there is rational `δ` with `0 < δ < 1/3` and `δ < ε` (explicitly `δ = ε/(1+4ε)`), so the gap is arbitrarily small among rational members of the family. All statements are proved in Lean by exact rational algebra; `moment_example_d10` certifies `δ = 1/10`: `b = 5/16`, `w_1 = 4/33`, `w_2 = 25/141`, `w_3 = 1088/1551`.

### 3.3 Contrast measures and exact weights

| Measure / support | Weights | `(m_1,m_2)` | Atom at `1`? | Gap below `1` |
|---|---|---|---|---|
| `μ_δ` on `{b(δ), 1-δ, 1}` | `(w_3, w_2, w_1)` above | `(1/2, 1/3)` | yes, `w_1(δ) > 0` | exactly `δ` (any rational `δ ∈ (0,1/3)`) |
| `ρ_1` on `{1/3, 1}` | `(3/4, 1/4)` | `(1/2, 1/3)` | yes, `1/4` | `2/3` |
| `ρ_0` on `{0, 2/3}` | `(1/4, 3/4)` | `(1/2, 1/3)` | **no** (top support `2/3`) | not applicable |

As `δ → 0⁺`, `(w_1,w_2,w_3) → (1/8, 1/8, 3/4)`, `1-δ → 1`, `b(δ) → 1/3`; the family converges weakly to `ρ_1` while its gap tends to `0`. So the same two moments are compatible with a positive gap `2/3`, with every smaller rational gap, and with no top atom at all. In particular:

**Corollary (`COUNTEREXAMPLE`).** No function of `(m_1,m_2)` alone can give a positive lower bound on the spectral gap of a positive self-adjoint contraction with cyclic vector. Any order-2 transfer-matrix moment bootstrap is obstruction-free only for the gap bound `0`. (This is an abstract spectral-moment statement, not a statement about actual 4D SU(2) Wilson transfer matrices, which have additional reflection-positivity/gauge structure not used here.)

---

## 4. Reproducibility files and logs

| File | Content |
|---|---|
| `Sharp.lean` | 661 lines; 32 theorems/defs in namespace `YM.earlier report`; import `YM.report.SDPIGram`; zero `sorry`/`axiom`/`native_decide`; compiled with `cd lean && lake env lean ../the working archive report/Sharp.lean` (exit 0). |
| `AxiomAudit.lean` | public companion: `import YM.earlier report.Sharp` + `#print axioms` for all 21 exported theorems. |
| `checks.py` → `checks.log` | pure-stdlib deterministic exact `Fraction` checks: **841 PASS / 0 FAIL**. Sections: A random rational `Block2` closure checks (120+ admissible instances plus identity checks), B first-order identity and `CBsharp ≤ CBold` (100 trials), C optimizer threshold/boundary/interior (60 trials), D earlier report extremizer values/frontier/failure below (exact), E moment family positivity/moments/gap on 60+ rational `δ` plus comparison measures. |
| `lean_audit.py` → `lean_audit.log` | pure-stdlib Lean tree audit: counts, imports, code-token scan, sorry locations, module drift, old-constant fidelity flags, `Sharp.lean` hygiene; **13 PASS / 0 FAIL** with explicit `FLAG` lines. |
| `run_axiom_audit.py` → `axiom_audit.log` | concatenates `Sharp.lean` + `#print axioms` into the approved temp dir, runs `lake env lean`; all 21 theorems report `[propext, Classical.choice, Quot.sound]`, returncode 0. |

---

## 5. Lean tree audit details and statement-fidelity flags

From `lean_audit.log` (snapshot of the public tree at execution time):

- **Counts:** `the public repository/lean`: 101 `.lean` files, 30,542 lines (README says 98 files; 3-file drift). Working `lean/YM`: 90 files, 26,260 lines.
- **Placeholder `sorry`:** exactly 3 code occurrences in both trees: `YM/ChallengeV02/YMChallengeV02.lean:625`, `YM/report/Target.lean:57`, `YM/report/Target.lean:75` - matches the README's declared 3.
- **Forbidden tokens:** 0 code occurrences of `axiom`, `admit`, `native_decide`, `implemented_by`, `unsafe` in the public tree.
- **Imports:** public import lines: 118 Mathlib, 7 Init, 163 `YM.*`, plus bare `import FluxSplit` and `import PinnedCore` in `YM/report/AxiomAudit.lean` (bare/non-package imports; cannot resolve as written under the Lake root without path adjustment). Working tree: 118 Mathlib, 1 Init, 160 `YM.*`.
- **Public-only modules:** 11 (`report/BlockAlgebra`, `report/Test`, `report/{AxiomAudit,FluxSplit,PinnedCore}`, `report/Counterexamples`, `W36Cavalry`, `report/SDPIGramUpgrades`, `W37B2/TransferTower`, `earlier report/{Core,AxiomAudit}`).
- **Code drift:** 86 of 90 common modules are code-identical after comment stripping; 4 differ in tactic scripts between working and public copies: `report/Constants.lean`, `report/Main.lean`, `report/SplitTheorem.lean`, `report/PinnedBox.lean` (e.g. public `PinnedBox.lean` has `nlinarith` without hint lists where the working copy has explicit hints). The theorem statements (not independently diffed here) should be re-checked by the integrator; flag only.
- **Old `/16` constants in public:** `earlier report/Core.lean` defines `K1star n0 a = n0*(1-a)^2/(16*(1+a))` and `optK`/`optDerivNum` with `4(u0+m)K1/m`; `report/SDPIGram.lean` has `conditional_gram_closure` with `K = K0 + 2K1 + 4*CA0*K1/m`. New `Sharp.lean` supplies the `/4` threshold and `CBsharp` sharp closure; recommended public integration path is to add `Sharp.lean` + `AxiomAudit.lean` (destinations `lean/YM/earlier report/...`) without overwriting the old modules.

---

## 6. Constraints, labels, and credits

- **Exact labels:** `sharp_scalar_gram_closure`, `CBsharp_sub_one_identity`, `CBsharp_le_old`, optimizer theorems, extremizer theorems, `moment_family`, `moment_gap_small` are **`PROVED`** (Lean kernel-checked rational algebra; standard axioms). The order-2 moment conclusion for transfer-matrix bootstrap is **`COUNTEREXAMPLE`** (abstract spectral-moment relaxation). Actual 4D SU(2) Wilson mass gap / Clay: **`OPEN`**.
- **Credits:** internal results used: earlier report (sharp block lemma `δ²≤αβκ`, sharp conditional closure and optimizer algebra), report/SDPIGram (rational `Block2` formalization), earlier report (rational extremizer), earlier report (old `/16` Lean core). No external code copied; no new external sources required for the exact algebra.

## 7. Files in this slot

`REPORT.md`, `Sharp.lean`, `AxiomAudit.lean`, `checks.py`, `checks.log`, `lean_audit.py`, `lean_audit.log`, `run_axiom_audit.py`, `axiom_audit.log`, `TestImport.lean` (scratch import probe), `scratch_moment.py` (pre-Lean numeric scratch).

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
