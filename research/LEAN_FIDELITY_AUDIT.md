# LEAN_FIDELITY_AUDIT - independent statement-fidelity audit of verified Lean modules

**Scope:** `lean/YM/{report,report,report,report,report,report,report}` vs the reports, reviews, and source audits (`research/{report,report,report,report,report,report,report}_LEAN_REPORT.md`, `research/{SMITH_AUDIT,CORE_REDERIVATION,RG_LEMMA_SPEC,V4_CORE_AUDIT,M3_PROBE,WILSON_PSTS_AUDIT}.md`, `review notes`, `CONOPS.md`).
**Method:** read the actual Lean definitions/statements and key proof bodies, not only the reports; ran one single-file `lake env lean` satisfiability check (`[internal archive]`, exit 0, warnings only, no `sorry`). I did not rerun the full `check_*` scripts or rebuild oleans; prior logs/reviews report standard-axiom audits. Static token scan found code-level `sorry` only in `lean/YM/report/Target.lean` (2 occurrences); no code-level `axiom`/`admit`/`native_decide` in the audited modules.

---

## 1. Per-module verdict table

| Group | Files / status | Statement-fidelity verdict | Key caveats (details in §2) |
|---|---|---|---|
| **report** | `Constants`, `Spectral`, `Definitions`, `Main`: proved, standard-axiom claims; `Target`: 2 `sorry` placeholders | **Core conditional spectral theorem and constants are sound and faithfully formalize the abstract semigroup step.** `Target.lean` is **not** the exact §3.5 theorem (missing `ω`/`hω`/`O` tie to Wilson measures). Definitions have interface over/under-specification. | Missing torus-limit hypothesis in placeholders; `CompactSimpleGroup` is not simple (admits U(1)/finite groups); `HasMassGapWitness` omits `v ∈ Ω⊥` from its type; `BPloc`/`Var`/`L2Norm` have no measurability guards. |
| **report** | `DyadicDefect`, `ThermalWeight`: fully proved arithmetic/thermal core; `SpectralCertificate`: proved semigroup lemmas + unproved `def … : Prop` targets | **Lemma 10.75 / Prop. 10.76 deterministic arithmetic and thermal vanishing are faithful (exact constants).** Abstract spectral lemmas are sound. `Theorem_10_18_statement` is **false as stated** because of `DeltaPerp`'s unbounded-supremum convention. | `DeltaPerp` uses `sSup` with no `BddAbove`; trivial-vacuum counterexample breaks `(d)↔(e)`; `NativeDecayTest` drops `t_j ≤ b_{N_j,P}`; `Prop_10_76_statement` is an abstract bound wrapper; `_h18` unused in `seed_to_hypothesis`. |
| **report** | `TransferPurity`, `TwistConstants`, `CovarianceDecay`: fully proved | **Faithful.** Counterexample to E_ROUTES (2.5) is valid; corrected constants/bounds match; covariance decay is a valid abstract Proposition 669 core and report bridge. | No corrections needed. Minor prose compression: `su3_twist_lower` takes the mean-square hypothesis directly, not `D`; compose with `mean_square_twist_bound`. `_hf` unused in covariance theorems (harmless). |
| **report** | `TubeCore`, `ReferenceOrbit`: fully proved; `Targets`: 2 plain `Prop` targets (both later proved in report) | **Scalar/deterministic tube matches RG_LEMMA_SPEC §3-§4.3** (modulo disclosed sharpening and non-strict `x_τ` bound). Non-vacuity witness `witnessParams`/`witness_step` is explicit. | `TubeParams.hQ : 0 < Q` excludes spec's `Q = 0` special case; `stopping_time_bounds` gives `X−3A/2 ≤ x_τ` (non-strict); `r0` used only in `condC1` (but `r ≤ r0` is derivable); `shooting_in_tube` assumes `hcont`/`hmono`. |
| **report** | `FlowMonotone`, `TwoLoop`: fully proved; both report `Targets` proved with exact imported types | **Two-loop (4.6)/(4.7) proofs are faithful** (`twoLoopLogLogEstimate_proved`, `twoLoopTunedWindow_proved` have exact report types). Scalar `(H4)` propagation is correct. | "Unconditional shooting from (H4)" overstates: `shooting_from_oneStepH4` still assumes bracket signs, far-start/tube-orbit family, and a single scalar `T` independent of `R` (coupled caveat correctly noted in report §3.4). |
| **report / report** | `Constants`, `PSTS`, `Exchange`, `Ascent`: fully proved; report repair/patch added `ascent_trace_bound` | **Matches V4_CORE_AUDIT source statements**; exchange/elongation/one-box are in fact the source's normalized-trace `Z_s` notation. `PSTS` is satisfiable (machine-checked trivial witness) and `BPrimeAlong`/`Tuning` are inhabited. | `PSTS` omits Prop. 29's simplicity clause and permits `r₁ = 1`; only a degenerate `BPrimAt` witness is formally available without Wilson Prop. 29; no theorem corrections needed. |
| **report** | `Tuning`, `Bridge`, `Endgame`, `Phase`: proved; `Target`: plain `Prop HasLimitBridge` | **Conditional arithmetic/bridge/endgame/Phase theorems are sound** given `TuningLimitData`. `TuningLimitData` fields are mutually consistent and instantiable (trivial and nontrivial). **But `HasLimitBridge T` is trivially true for every `T`** with a trivial `TuningLimitData`, so it does not isolate the intended Wilson-limit construction. | Machine-checked `hasLimitBridge_all`; `lat`/`latLim` are unconstrained abstract sequences not tied to `tuning.Zsys`; no nontriviality/faithfulness in the bridge. |

**Overall:** no kernel-level unsoundness in any declared-proved theorem was found, and no proved theorem was found to have false hypotheses silently baked in as axioms. The material problems are **placeholders/interfaces whose statements are weaker, vacuous, or false relative to what the campaign reports cite them for**.

---

## 2. Findings ranked by severity

### H-1 (High, report) - `HasLimitBridge` is trivially inhabited; the "open Wilson bridge" is vacuous as formalized

**Quotes / locations**
- `lean/YM/report/Target.lean:29-30`:
  > `def HasLimitBridge (T : Tuning) : Prop :=`
  > `  ∃ (D : TuningLimitData.{u, v}), D.tuning = T`
- `lean/YM/report/Endgame.lean:41-72` (`TuningLimitData`): fields are `tuning`, Hilbert space/semigroup/`Ω`, dense `ψ`, arbitrary `lat : ℕ → ℕ → Test → ℕ → ℝ`, `latLim`, convergence fields, and `lat_bound`. **Nothing ties `lat`/`latLim` to the PSTS family `tuning.Zsys`, to Wilson measures, or to a nontrivial limit.**
- `lean/YM/report/Endgame.lean:63-66`:
  > `lat_limit_p : ∀ (f : Test) (σ : ℕ), Tendsto (fun p => latLim p f σ) atTop (𝓝 (Complex.re ⟪centered Ω (ψ f), semigroup.evolve (σ : ℝ≥0) (centered Ω (ψ f))⟫_ℂ))`

**Machine-checked witness:** `[internal archive]` compiles (exit 0) and proves:
- `trivialPSTS : YM.report.PSTS` (satisfiable report structure);
- `trivial_BPrimeAlong : YM.report.BPrimeAlong trivialFamily 1`, `trivialTuning : YM.report.Tuning`;
- `trivialLimitData (T : Tuning) : TuningLimitData` with `H := ℂ`, trivial semigroup `evolve t = 1`, `Ω := 1`, `Test := ℂ`, `ψ := id`, `lat := 0`, `latLim := 0`;
- `theorem hasLimitBridge_all (T : YM.report.Tuning) : YM.report.HasLimitBridge.{0,0} T := ⟨trivialLimitData T, rfl⟩`.

**Why it matters:** `centered 1 f = 0`, so all limit/bound fields hold with `lat = latLim = 0` for every `T`. Thus `HasLimitBridge` is not an unproved mathematical bridge; it is provable for every tuning by a trivial Hilbert space. The genuine bridge would need `lat p N f σ` to equal the actual finite-lattice centered zero-temperature two-point smears built from `tuning.Zsys p N`, and/or require `D.Nontrivial`/faithfulness. The report's bottom line (“remaining gap is precisely the construction of a `TuningLimitData`… isolated as a plain `Prop` `HasLimitBridge T`”) is therefore misleading at the formal-statement level: **a trivial inhabitant exists**, and `spectral_gap_of_bridge` can be applied to it, yielding only a trivial-Hilbert-space gap conclusion.
**Correction needed:** either (a) add fields identifying `lat`/`latLim` with the Wilson-tuning lattice smears and require nontriviality/faithfulness, or (b) explicitly label `HasLimitBridge` as a *trivially satisfiable abstract interface*, not an open analytic statement, and avoid claiming the hard Wilson-limit gap has been reduced to it.
**Affects campaign claims?** Yes for any claim that “the only remaining gap is the unproved `HasLimitBridge` Prop”; does **not** affect the truth of the conditional theorem `TuningLimitData.spectral_gap` or the proved `Tuning`/`Bridge` arithmetic.

---

### H-2 (High for statement fidelity; Medium for proved theorems, report) - `Theorem_10_18_statement` is false as stated because `DeltaPerp` uses `sSup` on an unbounded set

**Quotes / locations**
- `lean/YM/report/SpectralCertificate.lean:171-175`:
  > `def DeltaPerp ... := sSup {m : ℝ | SpectralGapAt S m}`
  (docstring: `Δ_⊥ = sSup {m | SpectralGapAt S m}` with comment “with the convention `inf ∅ = 0` for the bounded-semigroup rate set”).
- `lean/YM/report/SpectralCertificate.lean:253-255`:
  > `def Theorem1018e ... (m : ℝ) : Prop := 0 < m ∧ m ≤ DeltaPerp S`
- `lean/YM/report/SpectralCertificate.lean:262-270`: `Theorem_10_18_statement` asserts for all `m > 0`:
  > `(Theorem1018c RD m ↔ Theorem1018d S m) ∧ (Theorem1018d S m ↔ Theorem1018e S m)`

**Counterexample.** Take `E = ℝ`, `S.U t = id` for all `t`, `S.omega = 1` (an `OSemigroup`). Then:
- `Ω⊥ = {0}`, so `SpectralGapAt S m` holds for **every** `m > 0`; `VacuumUnique S` holds; hence `Theorem1018d S m` is true for every `m > 0`.
- `{m | SpectralGapAt S m} = (0, ∞)`, which is unbounded above. In Mathlib v4.37, `Real.sSup_def` returns `0` when the set is not bounded above (`Mathlib/Algebra/Order/Archimedean/Real/Basic.lean:118-120, 142`; `Real.sSup_empty = 0`). Hence `DeltaPerp S = 0`.
- Therefore `Theorem1018e S m` is false for every `m > 0`; `(d) ↔ (e)` fails. So `Theorem_10_18_statement` is false for a legitimate `OSemigroup` and `RateData` (choose any total `RateData` on `E = ℝ` by taking `f` spanning the zero subspace; or any total family).

Smith's Theorem 10.18 uses `Δ_⊥ = inf spec(H|_{Ω⊥}) ∈ [0, ∞]`, with `inf ∅ = ∞`, and additionally concludes `Δ_⊥ = Δ = inf(spec H \ {0})` when `Δ_⊥ > 0`; the Lean `DeltaPerp` convention changes the unbounded/trivial case and drops the `Δ_⊥ = Δ` assertion. The report's statement that `DeltaPerp` is “equivalent” to the paper's `inf spec` (report report §5 item 6) is not valid at the unbounded endpoint.

**Impact / correction:** `Theorem_10_18_statement`, `Prop_10_71a_statement`, `Prop_10_76_statement` are `def : Prop` (not proved); `seed_implies_theorem1018b` and `seed_to_hypothesis` take them as hypotheses. No proved theorem becomes unsound. But the claimed “full (a)⇔(b)⇔(c)⇔(d)⇔(e) equivalence” placeholder is not a correct formalization and cannot be proved as stated. Fix by defining `DeltaPerp` in `WithTop ℝ`/`ENNReal` with `sSup` (or requiring `BddAbove`), or by adding `Ω⊥ ≠ {0}`/nontriviality and amending `(e)` accordingly; also add the `Δ_⊥ = Δ` equality if claiming full fidelity.

---

### M-1 (Medium, report) - `Target.lean` placeholders are not the exact §3.5 One Cube statement; `hω`/`StateZ4`/`O` tie is absent

**Quotes / locations**
- `lean/YM/report/Target.lean:9-11`:
  > “This file contains the exact §3.5 One Cube main target statements from `research/WP2_STATEMENT_SPEC_CUBE.md`…”
- `lean/YM/report/Target.lean:42-56`: theorem `continuum_spectral_gap_of_BPloc` has only `hBP` over `IsWilsonMeasure G (β k) L μ` and an **arbitrary** `(CL : ContinuumLimitData G a0 ha0 β)`; there are no `(ω : ℕ → StateZ4)`, no `hω : IsTorusLimitAlong ...`, and no `O` tying the CL's `Obs/ω/O` (`Definitions.lean:302-329`) to the finite-torus Wilson measures.
- `WP2_STATEMENT_SPEC_CUBE.md` §3.5 (lines ~396-412) explicitly requires `ω`, `hω`, `O`, and `CL : ContinuumLimit G a0 ha0 β ω O`.

**Why it matters:** Because `CL` is unconstrained by `hBP`, the placeholder statement asks to deduce `HasGapAndSimpleZero` for an arbitrary abstract `ContinuumLimitData` from a hypothesis about unrelated finite-torus Wilson measures. That is **different from (not a weaker form of)** the intended conditional theorem; `Main.lean`'s abstract spectral step cannot close it without the missing torus-limit link. The report report's blocker 1 acknowledges `hω` is not represented, but `Target.lean`'s header still claims “exact §3.5”, and the report says the two target statements are “the §3.5 main theorem with all `BP_loc`/tuning/tori hypotheses.”
**Correction needed:** add a concrete `StateZ4`/`IsTorusLimitAlong` interface and make `CL` depend on `ω,O` with `hω`; or explicitly label the placeholders as a weakened abstract surrogate.
**Affects campaign claims?** Yes: do not cite the two `Target.lean` declarations (which are `sorry` anyway) as the exact WP2 main theorem; the proved part is only `Main.lean` conditional on `CL.DyadicBound m`.

---

### M-2 (Medium, report) - “Unconditional shooting from `(H4)`” is still conditional on bracket/endpoint/far-start data, and only for a fixed scalar `T` independent of `R`

**Quotes / locations**
- `lean/YM/report/FlowMonotone.lean:173-183`:
  > `theorem shooting_from_oneStepH4 ... (hH4 : OneStepH4 T P.X)`
  > `(hstep : ∀ a ∈ Set.Icc lo hi, ∀ k, YM.report.Step P (flowIter T k a) (r a k) (flowIter T (k + 1) a) (r a (k + 1)))`
  > `(htube0 : ∀ a ∈ Set.Icc lo hi, YM.report.Tube P a (r a 0))`
  > `(hfar : ∀ a ∈ Set.Icc lo hi, P.X + (3 * P.A / 2) * (N : ℝ) ≤ a)`
  > `(hlo : flowIter T N lo ≤ h) (hhi : h ≤ flowIter T N hi) : ...`
- `lean/YM/report/FlowMonotone.lean:27` calls this “Cor. 4.2(1) exact shooting from `(H4)`, with continuity and strict monotonicity of the terminal map proved rather than assumed”, and `research/report_LEAN_REPORT.md` §1 table calls it “unconditional shooting from `(H4)`”.

**What is actually proved:** `(H4)` ⇒ continuity/strict monotonicity of `T^N`, so the IVT applies **provided** (i) a whole family of tube orbits `x_k(a) = T^k(a)` exists on `[lo,hi]` satisfying all `Step`/`Tube`/far-start hypotheses, and (ii) terminal bracket values `F_N(lo) ≤ h ≤ F_N(hi)` are supplied. Cor. 4.2(1) in `RG_LEMMA_SPEC` claims existence of `x_0^*` from `(H1)-(H4)` by deriving those endpoint signs from two-loop bounds; those endpoint derivations and the existence of a uniform family are not formalized here. In addition, `x` is a single scalar map of `a`, not dependent on `r`, so the coupled `(x,R)` system's `(H4)` issue is outside the theorem (the report report itself correctly flags the coupled caveat in §3.4).
**Correction needed:** reword “unconditional” to list the bracket/far-start/family hypotheses; state explicitly that this proves the IVT/monotonicity step conditional on those inputs, not the full Cor. 4.2(1) from `(H1)-(H4)`.
**Affects campaign claims?** Yes only for wording such as “Cor 4.2(1) fully checked from `(H4)`”; the mathematical IVT propagation and `(4.6)/(4.7)` theorems remain valid.

---

### M-3 (Medium-low, report) - `CompactSimpleGroup` is not a compact simple group; it admits `U(1)` and finite groups; rep measurability/relation to Haar is absent

**Quotes / locations**
- `lean/YM/report/Definitions.lean:98-111`:
  > `class CompactSimpleGroup (G : Type*) extends Group G, TopologicalSpace G, MeasurableSpace G, CompactSpace G, T2Space G, BorelSpace G, SecondCountableTopology G where`
  > `  isTopologicalGroup : IsTopologicalGroup G ... N : ℕ ... rep : G → Matrix (Fin N) (Fin N) ℂ ... rep_unitary ... rep_injective`
- Docstring lines 95-97 says Lie-theoretic simplicity is “intentionally left to WP0's final `CompactSimpleGroup` class” and “must not be instantiated by a finite abstract group in the Clay statement.”

**Why it matters:** `U(1)` with its 1-dimensional faithful unitary representation, and every finite abelian group in a faithful regular permutation/unitary representation, satisfy all class fields (with discrete topology for finite groups, Haar counting measure). There is no `ConnectedSpace`, Lie-group, or simple Lie algebra field, and no continuity/measurability hypothesis on `rep`. Thus any theorem proved under `[CompactSimpleGroup G]` would apply to these non-simple groups; the class name and docstring's “must not” are not enforced. The report report discloses simplicity is left to WP0, but not that the class is satisfied by abelian/finite groups and that `wilsonAction`'s measurability is unproved (so `IsWilsonMeasure` could be empty in a pathological instance).
**Correction needed:** rename to `CompactGroupWithFaithfulRep` (or add connected/Lie/simple hypotheses) before citing Clay-scope results; add `Continuous rep`/measurability if `IsWilsonMeasure` is to be non-vacuous.
**Affects campaign claims?** Not the abstract spectral theorem; affects any claim that the report interface itself encodes “compact simple gauge group” or that `IsWilsonMeasure` necessarily exists.

---

### L-1 (Low, report) - `HasMassGapWitness` omits `v ∈ Ω⊥` from the definition, while report/proof prose say “in `Ω⊥`”

- `lean/YM/report/Definitions.lean:366-375`:
  > `def ContinuumLimitData.HasMassGapWitness ... (m : ℝ) : Prop := 0 < m ∧ ∃ v : CL.H, v ≠ 0 ∧ (∀ τ : ℝ≥0, 0 < τ → ‖CL.semigroup.evolve τ v‖ < ‖v‖) ∧ (∀ τ, ‖CL.semigroup.evolve τ v‖ ≤ Real.exp (-m * τ) * ‖v‖)`
- `lean/YM/report/Main.lean:103-104` obtains `⟨v, hv_orth, hv_ne⟩` then refines `⟨hm, v, hv_ne, ...⟩`, so the orthogonality is proved internally but dropped from the theorem type. (report's `mass_gap_witness` at `Endgame.lean:181-185` **does** include `v ∈ (span ℂ {Ω})ᗮ`.)
- **Correction:** add `v ∈ (Submodule.span ℂ {CL.Ω})ᗮ` to the witness definition/theorem, or adjust report wording. Low impact; strict contraction already rules out the pure-vacuum case.

---

### L-2 (Low, report) - Interface drops Smith's upper time bound in `NativeDecayTest`; several abstract wrappers are not the paper's objects

- `lean/YM/report/SpectralCertificate.lean:212-218` (`NativeDecayTest`): requires `Ns → ∞`, `ts → ∞`, `ts j = RD.a (Ns j) * k`, and eventual `corr ≤ exp((-m+ε) ts)`, but **no** `t_j ≤ b_{N_j,P}` bound present in Smith Definition 10.15 (`SMITH_AUDIT` §1.5: `t_j ≤ b_{N_j,P}` and `t_j ≤ ℓ_N − 2a_N(n_{N,P}+1)`). This makes the abstract test weaker/more permissive. Correction: add the finite-time validity bound if claiming Definition 10.15 fidelity.
- `lean/YM/report/SpectralCertificate.lean:342-366`: `Prop1076Data` does not tie `q` to `C_* sup_{N≥K} D_N(h;ℓ0)`; it just assumes `q`, `gap_bound`, `thermal_bound`. `Prop_10_76_statement` is then an abstract banded wrapper (and `UniformGapCondition` follows directly from `gap_bound` + `q<1`), not the paper's fixed-box-defect seed. Relabel as abstract sufficient data; no proved theorem affected.
- `lean/YM/report/SpectralCertificate.lean:401-417` (`seed_to_hypothesis`) has `(_h18 : Theorem_10_18_statement RD)` unused; reports saying “Theorem 10.18 plus … yields” overstate the logical dependence (it is not needed for the proved conclusion). Low.
- Also note `Theorem_10_18_statement` is a `def : Prop`, not a theorem, despite its name; `#print axioms` lines for it in `report_axioms.log` reflect definitional classical constants, not a proof. Reports correctly call it unproved; maintain that label.

---

### L-3 (Low, report) - `Q = 0` special case omitted; `x_τ` strict bound weakened; `r0` only in `(C1)`

- `lean/YM/report/TubeCore.lean:54`: `hQ : 0 < Q`; `TubeParams` forces `η = 3Q/(1−ρ)` and excludes the `Q = 0` special case (`RG_LEMMA_SPEC.md` §3 says `Q=0` uses any `η>0` with `1−ρ−κX_*^{-2}−C₂ηX_*^{-(q+2)}<1`). Report lists `0<Q` but does not flag omission of the `Q=0` branch; the scalar core claim “all PROVED-CONDITIONAL declarations” should say generic `Q>0` only.
- `lean/YM/report/TubeCore.lean:434`: `P.X - 3 * P.A / 2 ≤ x τ` (non-strict) vs spec `x_τ > X_* - 3A/2`; report explicitly discloses this.
- `r0` appears only in `condC1 : η * X ^ (-q) ≤ r0`; `Tube` does not explicitly require `r ≤ r0`, but `r ≤ η x^{-q} ≤ η X^{-q} ≤ r0` follows from `X ≤ x`, `q ≥ 0`, and `C1`, so no hidden strengthening. `stopping_time_bounds` lower/upper real bounds are equivalent to the integer ceil/floor bounds for integer `τ`.

---

### L-4 (Low, report) - `PSTS` omits Prop. 29's simplicity and only degenerate `BPrimAt` witness is formally explicit

- `lean/YM/report/PSTS.lean:58-66` (`TransferSpectrum`) allows `r 1 = 1`; e.g. `lam0=1`, `r=(1,1,0,…)`, `part=2` satisfies `PSTS` (then `trace_eq` reads `2 = 1^M(1^M+1^M)` for every `M ≥ 3`), so `PSTS` is strictly weaker than v4 Prop. 29's “simple” clause. report report caveat 2 mentions spectral encoding but not this missing simplicity clause (WILSON_PSTS_AUDIT §3.4 notes it; core does not use it).
- Satisfiability verified: `trivialPSTS` in `SatisfiabilityWitness.lean` (part=1, lam0=1, r₀=1, rᵢ=0 for i≥1) compiles; `trivial_BPrimeAlong : BPrimeAlong trivialFamily 1` and `trivialTuning : Tuning` also compile. Thus the structure is **not inconsistent/vacuous by emptiness**, and `BPrimeAlong`/`MPrimeAlong` are inhabited. However, this witness has `D=0` and all `r_j=0` (`j≠0`), so it does not demonstrate the intended nondegenerate Wilson spectral content; a nontrivial `PSTS` instance from Wilson Prop. 29 remains unformalized.
- `MPrimAt`/`BPrimAt` do not carry `3 ≤ T₀`; all theorems using them take `hT0 : 3 ≤ T0` (fine; interface duplication). `Exchange.lean` `exchange_identity`/`elongation`/`one_box_controls` use `ZS` (normalized trace); source v4 notation `Z_{(m,b,c)}(T)` is the normalized trace, so these match (checked against extracted v4 lines ~4940-5135; no correction). `ascent_trace_bound` matches Theorem 12(c).

---

### L-5 (Low, report) - no statement-fidelity defect found; minor prose compression

- `lean/YM/report/TwistConstants.lean:151-177` counterexample is valid: `r=(1,1/2)`, `D=8 log(8/5)` satisfies (2.4) with equality and violates `16 log(4/3) ≤ D` since `16/9 > 8/5`. The corrected statements (`twist_Q_le_exp_eight`, `twist_Q_lt_rational`, `zero_flux_weight_gt_rational`, `nonzero_flux_weight_lt_rational`, mean-square/order-two/SU(3)) are faithful to the corrected E_ROUTES §2.2.
- Report wording “`su3_twist_lower`: under `D ≤ 2/137`” is a composition shortcut; the theorem itself takes `hms : exp(-1/548) ≤ (∑ r²)/27` (`TwistConstants.lean:325-328`), with `mean_square_twist_bound` supplying `hms` from (2.4)+`D≤2/137`. No correction needed.
- `CovarianceDecay.lean:141-164` `_hf` is unused (only `g⊥Ω` is needed for the Cauchy-Schwarz bound); harmless. The quadratic/dense bridges match Prop. 669's diagonal-to-cross-correlation step; statement is for integer `n`, with no claim of the full spectrum equivalence (report states this caveat).

---

## 3. Key consumer-claim checklist

| Consumer claim | Result |
|---|---|
| **report Lemma 10.75 / gap constants** | **Pass.** `Cstar=1708/25`, `sStar=2/137`, `qMax=3416/3425`; `dyadic_defect_bound` exact `C*⁻¹ q^{2^j}`; `excited_trace_bound` `(50/1708) q^{2^{j-1}}`; `gap_m_pos/le` use `ℓ0⁻¹ log(3425/3416)` with explicit `0<δ0`. Prompt's `2^{-2^j}/C*` correction and conditional `dyadic_defect_bound_half`/`qMax_gt_half` verified. `ThermalWeight` matches Prop. 10.76(b) under stated `N/2^{j_N}→0`. |
| **report spectral theorem + Target** | **Spectral theorem passes** (proved for arbitrary complex Hilbert `SpectralLimitData`; `HasSpectralGapAndSimpleZero` follows from dyadic bound via dense range and self-adjoint semigroup). **Target does not pass** as exact §3.5 statement (M-1; existing `sorry` placeholders). `Constants` pass. |
| **report counterexample / covariance decay** | **Pass.** Counterexample mathematically verified; `CovarianceDecay` proves off-diagonal decay from norm/quadratic/dense quadratic bounds and report bridge; no hidden finite-dimensional restriction. Report's E_ROUTES correction is valid. |
| **report / report invariant tube** | **Pass on scalar core** (L-3 minor omissions); both report `Targets` are proved by report with exact types. `shooting_from_oneStepH4`/`shooting_in_tube` are conditional on bracket/far-start/orbit-family hypotheses; `shooting_from_oneStepH4` is scalar fixed-`R` only (M-2). Non-vacuity witness `witnessParams`/`witness_step` and `oneStepH4_twoLoopMap` verified by inspection. |
| **report / report PSTS constants / ascent** | **Pass** (L-4: missing simplicity; trivial satisfiability witness; no statement changes in report repair per file diff/report; `ascent_trace_bound` present and matches Theorem 12(c)). `MPrim_implies_BPrime`, `BPrime_implies_purity_le`, `MPrim_of_Xc_le_xStar`, `ascent_gap`, `ascent_pressure` align with V4_CORE_AUDIT constants/statements. |
| **report tuning / bridge / endgame / HasLimitBridge** | **Conditional chain passes** (`Tuning`, `cube_gap_physical`, `cube_trace_physical`, `eventually_gap_and_trace`, `Bridge` dyadic midpoint convexity, `Endgame.spectral_gap`, `Phase`). **`HasLimitBridge` is trivial/vacuous as formalized (H-1).** `TuningLimitData` fields are mutually consistent (both trivial and a nontrivial `H=ℂ², U=diag(1,e^{-Δ t})` instantiation are mathematically available; trivial witness is machine-checked). |
| **Vacuity / Prop placeholders** | report `Target.lean` has 2 code `sorry`s (not proved); report `Theorem_10_18_statement`/`Prop_10_71a_statement`/`Prop_10_76_statement` are `def : Prop` (not theorems; H-2/L-2); report `Targets` are proved in report; report `HasLimitBridge` is a `Prop` that is trivially true (H-1). No other code-level `sorry`/`axiom` found. |

---

## 4. Corrections needed (consolidated)

1. **report:** strengthen `TuningLimitData`/`HasLimitBridge` to tie `lat`/`latLim` to the Wilson-tuning lattice data (`tuning.Zsys`) and require nontriviality/faithfulness; otherwise relabel `HasLimitBridge` as a trivially satisfiable interface and remove any claim that it isolates the hard continuum-limit bridge. *(H-1)*
2. **report:** fix `DeltaPerp` (use `WithTop ℝ`/`ENNReal` or require `BddAbove`) or restrict `Theorem_10_18_statement` to nontrivial `Ω⊥`; add `Δ_⊥ = Δ` if claiming complete Smith fidelity. Add `t_j ≤ b_{N_j,P}` to `NativeDecayTest` if claiming Definition 10.15; relabel `Prop1076Data`/`Prop_10_76_statement` as abstract sufficient bounds; remove unused-`h18` dependence from prose. *(H-2, L-2)*
3. **report:** either add `StateZ4`/`IsTorusLimitAlong`/`O`/`hω` to `Target.lean` or explicitly mark them as weakened abstract placeholders rather than “exact §3.5”; rename/supply `CompactSimpleGroup` with simplicity/Lie hypotheses before Clay-scope citation; add `v ∈ Ω⊥` to `HasMassGapWitness`; add measurability/continuity fields if claiming `IsWilsonMeasure` existence. *(M-1, M-3, L-1)*
4. **report:** document that `TubeParams` covers `Q > 0` only; reword “unconditional shooting from `(H4)`” to include terminal bracket, far-start/tube-orbit-family, and fixed-scalar-`T` hypotheses. *(M-2, L-3)*
5. **report:** record in the report that `PSTS` omits Prop. 29's simplicity (allows `r₁=1`) and that the machine-checked `BPrimAt` witness is degenerate; no theorem statement change required. *(L-4)*
6. **report:** none found.

---

## 5. Bottom line for the campaign

- The **proved abstract/scalar cores stand**: report dyadic-defect/thermal arithmetic, report purity/twist/covariance core (including the valid refutation of the E_ROUTES (2.5) strengthening), report scalar tube/two-loop estimates (with exact report target theorems proved in report), report PSTS/ascent core (satisfiable abstract structure, standard-axiom proofs per audit logs), and report's conditional tuning/bridge/endgame semigroup chain.
- **Do not cite as formalized/decided:** report's `Target.lean` as the exact §3.5 theorem (and `CompactSimpleGroup` as Clay simple-group scope); report's `Theorem_10_18_statement` as a correct/provable full Smith Theorem 10.18 statement; report's `HasLimitBridge` as a substantive open bridge (it is trivially inhabited); and “unconditional Cor 4.2(1) from `(H4)`” without the bracket/far-start/coupled caveats.
- No finding here makes a **proved** Lean theorem false or introduces an unproved axiom; the findings concern placeholder/interface fidelity, vacuity of the bridge, and citation scope. Independent machine-checked satisfiability witness: `[internal archive]` (exit 0; see `satisfiability_witness.log`).

---

### Artifact provenance
- Audit scratch/witness: `[internal archive]`
- Compile log: `[internal archive]`
- Shared Lean files inspected read-only under `lean/YM/`.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
