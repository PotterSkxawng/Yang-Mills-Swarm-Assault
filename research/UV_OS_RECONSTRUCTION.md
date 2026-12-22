# UV-transfer, OS reconstruction E1/E4, Wightman fields and (I1)/(I2) - decisive gap audit

**Scope:** Attack the remaining existence-half gaps of Smith's 2026 construction: UV-transfer (Remark 4.7), `β_B > 0`, OS E1/E4, Wightman fields, and the OPE/Ward inputs (I1)/(I2). Determine what follows from Smith's estimates or from the 2026 an external claim existence result and what remains genuinely open.

**Labels:** `QUOTE` = verbatim source text (locator given); `PROVED` = elementary statement-level logic/dependency checked here; `PROVED-CONDITIONAL` = follows from named unproved/source-check inputs; `PROOF SKETCH WITH GAPS` = substantial argument exists but an essential input is unproved; `OPEN` = not proved in the cited material; `RED FLAG` = blocks prize-grade/standard-form reuse.

---

## 0. Bottom line (decisive verdict)

1. **No item in the requested list is closed unconditionally by Smith's estimates.** Smith's estimates give conditional/deterministic reductions only. The genuinely missing Smith inputs remain: the printed-source reading behind UV-transfer (Remark 4.7), **(I1)**, **(I2)**, and the IR/mass-gap input **E** (Hypothesis 10.16), with **E1 and Wightman additionally requiring (I2)** through the Ward identity, and **E4 requiring E**.
2. **an external claim 2026 formally supplies analogues, not these gaps, and not a prize-grade human proof.** In its own project definitions the external claim submission is machine-checked and claims fixed-volume UV convergence, per-phase Wightman reconstruction, component OS including clustering, stress tensor/Ward identity, and OPE bounds. But: it is a different RG/coupling/field construction; its independent OS bridge is only the selected centered stress-trace scalar hierarchy on diagonal-flat (zero-diagonal) Schwartz tests; it is not matched to standard Streater-Wightman/OS on all fields, unrestricted tests, or contacts; it proves **no mass gap, no mixed clustering, no unique vacuum**; and the committee itself says the human proof is not fully understood and final human assessment is pending. It **does not prove** Smith's `Remark 4.7`, `β_B>0`, `(I1)`, `(I2)`, scalar-sector E1, or exponential E4.
3. **`β_B > 0`** is not a new analytic gap if Balaban's printed CMP 119 p.255 (2.6) is accepted (secondary transcription: “`β_0 > 0 can be chosen arbitrarily small`”; LF2 p.389 uses `β_0=1/7`). It is a **statement-lock / print-check** item: Smith's Theorem 4.1(B4) and Lean `B4C` record only `0 ≤ β_B`, while Prop. 4.30's `γ` choice fails at `β_B=0` (Smith's own final proof says so). Status: `PROVED-CONDITIONAL` on print verification, `OPEN` until that check.
4. **Remark 4.7 UV-transfer** is Smith's explicitly unprinted reading of Balaban's (B4): replace printed two-sided (0.31) by the pairwise comparisons (2.6), consequences (2.7)-(2.9), the summation inequality, upper half of (0.31) at every step and lower half on windows `≥n_0`. Smith's Prop. 4.30/Thm 4.8(ii) proves exactly those comparison/summation properties conditional on `β_B>0` and smallness. Accessible secondary transcriptions/sweeps say CMP 119 Thm 1's proof uses only these and not the literal lower half on the last `n_0` steps, but there is **no human print line-by-line verification** (and a page discrepancy p.246 vs 248). Status: `PROOF SKETCH WITH GAPS` / `OPEN` (source-reading). It is **not** proved by Smith's estimates alone and **not** proved by an external claim's different RG theorem.
5. **OS E1/E4.** Smith proves unconditionally only E0′ (linear growth), E2 (reflection positivity), E3 (symmetry), translations and `B_4` covariance, derivatives/contacts. E1 (continuous O(4) covariance) is only for the **scalar sector** on tests vanishing to all orders on diagonals, under **Hypothesis 10.16 and (I2)** (the proof uses F3/Ward canonical contact); E4 (clustering) is only for coordinate spatial directions with rate `m>0`, under **Hypothesis 10.16**. Nonscalar frame E1 needs extra unproved `(SD)` on two-frame lists, Ward on frame lists, and `(AN)`. an external claim formally claims component OS including clustering and per-phase Wightman, but only qualitatively per component, with no rate/mass gap, no mixed clustering, and only a scalar diagonal-flat independent OS bridge. E1/E4 remain genuinely open in standard/human/prize form.
6. **Wightman fields.** Smith's Theorem 11.5 reconstructs a Wightman theory only under Hypothesis 10.16, on the scalar-sector subspace `H_0` and only for fields `D_0` (`O_s` and derivatives); E1 (hence I2) enters; it explicitly proves neither restriction across spatial coincidences nor individual sharp-time operator fields, and no 20 frame components/stress field in the Wightman theory. an external claim formally reconstructs Wightman theories per component phase (selected phase in October public target; all phases per group report for November/source), but in a project-local PVM encoding not formally matched to Streater-Wightman (joint temperedness not explicit; independent OS scalar-only; no unique vacuum for mixed theory; no mass gap; human review lacking). Open in standard/prize form; formal per-component supply only.
7. **(I1)/(I2).** Both are genuinely open in Smith and cannot be derived from Smith's other estimates. (I1) is the joining-scale history-weighted local-norm conditional expectation for born coefficients; Smith's averaged localization and global-spectator lemma explicitly do not imply it. (I2) is the increment-birth bound (IB); Smith's own Remark says it needs the OPE of the residual `R_ν` against frame fields with coincident subtractions, whose dictionary is not contained in Theorem 7.43, and that theorem itself takes (I1). an external claim's formal OPE bounds and formal stress/Ward identity concern its own construction and do not prove Smith's (I1)/(I2).
8. **Only reductions established here (not proofs of the premises):** `E ⇒ E4` (coordinate directions, rate `m`); `E + I2 ⇒ E1` (scalar sector, noncoincident tests, via F3 Ward); `E + I2 + E1 ⇒` scalar-sector Wightman reconstruction on `H_0`; `(I1)` applied to a dictionary containing `R_ν` plus the coincident-subtraction singularity bound `⇒ (I2)`; `β_B>0 + Remark-4.7-reading ⇒` Prop. 4.30/UV-transfer properties (already Smith's algebra). All premises remain open/print-pending.

---

## 1. Detailed gap audit

### 1.1 UV-transfer: Remark 4.7 and `β_B > 0`

**QUOTE (Smith `sec03.tex:558-598`, Remark `s03:rem:B4coupling`; PDF Remark 4.7):**
> “Theorem~1 of \cite{Bal88b} (p.~262), which \cite[Theorem~1]{Bal89b} completes, is stated for coupling sequences satisfying the two-sided bound (0.31) of \cite{Bal87}, cited there as (I.0.33). In the text of \cite{Bal88b} that bound is referred to at two places only: in the statement of Theorem~1, and on p.~246, where a second possible choice of the small-field threshold `ε_0` … is described and not adopted … The properties of the coupling sequence that enter the construction are the bound `g_k ≤ γ_B`; the comparisons (2.6) between pairs of steps … with their consequences (2.7)-(2.9) …; and the summation inequality by which (2.46) is derived from (2.44) on p.~263. … Proposition~\ref{s03:prop:uv} below proves the comparisons (2.6) for every pair of steps, the summation inequality, the upper half of (0.31) at every step, its lower half on every window of length at least `n_0 = ⌈8E/A_L⌉` … in place of the two-sided bound (0.31). **This is a reading of the proofs in \cite{Bal88b,Bal89a,Bal89b}, resting on the locators above, and not a printed statement.** The lower half of (0.31) on the last `n_0` steps, `u_k−u_N ≥ c(N−k)\log L` with a fixed constant `c>0`, would require the last increments `B_{k+1}` to be positive, and the band of Theorem~\ref{thm:trajectory}(ii) does not give this.”

**QUOTE (Smith `sec03.tex:2673`, start of §4.6 UV stability):**
> “Let `β_B ∈ (0, 1/7]` be the constant `β_0` of the comparison inequalities \cite[(2.6)]{Bal88b} …”

**QUOTE (Smith `sec03.tex:4003-4010`, proof of Theorem 4.8(v)):**
> “each depends only on fixed constants and holds for every sufficiently small `γ>0` (for \eqref{s03:eq:gammaUV} because `β_B > 0` and `θ_B > 0` make its right-hand sides positive; **with `β_B = 0` its first condition, `D'γ^2 ≤ 0`, would fail for every `γ>0`**) …”

**QUOTE (Smith `sec03.tex:2681-2690`, Prop. `s03:prop:uv`):** under the smallness conditions (4.28), for all `0≤m<n≤N`,
> “`g_n ≤ (1+D'g_n^2(n−m))^{1/2}g_m ≤ (1+β_B)(n−m)^{1/2}g_m,  g_m ≤ (1+β_B)g_n`”
and the summation inequality `Σ_{j≤n}g_j^{κ_*} ≤ (γ^2+C_{κ_*})γ^4 g_n^{κ_*−6}`; “Consequently Theorem 4.1(B3), and (B4) in the form of Remark 4.7, apply at every step `k≤N` … and Theorem 4.8(v) holds.”

**Sources on printed Balaban (secondary, not print-verified here; `L10_STATUS.md` §§1,4 and `SMITH_RG_CLOSURE_ROUND2.md` §2):**
- `QUOTE` via secondary transcription of CMP 119 p.255 after (2.6): “where `n>m`, and **`β_0>0` can be chosen arbitrarily small, if `g` is sufficiently small**.” LF2 p.389 uses `β_0=1/7` (search-indexed snippet).
- `QUOTE`/corroboration: CMP 119 Theorem 1 *states* the literal (0.31) hypothesis, but accessible secondary page sweeps say its proof uses only (2.6)-(2.9), the summation inequality, upper half of (0.31), and lower half on windows `≥n_0`; the literal (0.31) occurs only in a non-adopted alternative `ε_0` on p.248 (Smith cites p.246). This is **corroborated, not human print line-checked**.

**Assessment.**
- **`β_B > 0`:** `PROVED-CONDITIONAL` on printed CMP 119 p.255 (2.6) / LF2 p.389; it is a **statement gap** in Smith's Theorem 4.1(B4)/Lean `B4C` (`0≤β_B`) and Lean `RGIn.hβB`; fix B4 by adding `0<β_B` with citation and fix `β_B` before `γ` (finite exponent list in (2.7)-(2.9) must be checked). **Not proved by Smith estimates** (Smith assumes it at `sec03.tex:2673` and uses positivity in (4.28)); **not touched by an external claim** (no Balaban CMP 119 statement).
- **Remark 4.7 reading:** `PROOF SKETCH WITH GAPS` / `OPEN` (source verification). Smith's estimates prove the *properties* (2.6)-(2.9)+summation+upper/lower-window bounds conditional on `β_B` and smallness; the remaining claim is a statement about which inequalities Balaban's printed proof actually uses. Smith's estimates cannot prove that bibliographic/source claim, and an external claim's formal UV theorem uses its own RG map/scheme and does not establish Balaban's (B4) or Smith's Prop. 4.30/Thm 4.8(v). **No internal substitution.**
- **Adjacent named readings not listed in the four gaps but on the same existence path:** (B5)/(B6) readings (Lemmas 4.5, 4.6, 4.34; Remarks 4.2-4.4, 4.6) and the §4.5 one-loop coefficient chain (Lemmas 4.18-4.21, Prop. 4.23, Thm 4.24; Lean partial/named inputs) remain named/print-check items; closing Remark 4.7 alone does not close them (`L10_STATUS.md` §§3,5; `SMITH_RG_CLOSURE_ROUND2.md` §4). Also literal L10 (second-order coupled flow) stays `OPEN` in the published record; Smith's exact shooting is a containment proof, not the literal two-loop flow.

---

### 1.2 (I1): joining-scale local-norm form of the OPE input

**QUOTE (Smith `sec06.tex:2852-2873`, Remark `s06:rem:UVL`; PDF Remark 7.23, quoted in `SMITH_SECTIONS7_11.md`):**
> “Theorem~\ref{s06:thm:averaged-UVL} proves the averaged estimate \eqref{s06:eq:UVL} for the admitted families. … It does not assert the stronger statement for every bounded off-chart extension satisfying only (H1). … The second is assumed and is the input (I1) of Theorem~\ref{thm:main}: the conditional expectations of the born coefficients in the joining-scale history-weighted local insertion norm of \eqref{s06:eq:joint-size}. **The averaged estimate and the tower property do not imply it: the history-weighted norm has to be produced by the density/operator representative and its scalar cavities, and the original mass of a prescribed persistent component cannot be transferred to a normalized function after the fact.** It is not used in Theorem~\ref{s06:thm:scalar} or in the averaged results just listed.”

**QUOTE (Smith `sec06.tex:4763-4768`, Theorem `s06:thm:ope`; PDF Theorem 7.43):**
> “Assume the input (I1) of Theorem~\ref{thm:main}, the joining-scale local-norm assertion of Remark~\ref{s06:rem:UVL}, for the sources and words used in this theorem; the global-spectator form is Lemma~\ref{s06:lem:spectator}.”

**What Smith does prove:** averaged UV localization `s06:thm:averaged-UVL` (`sec06.tex:2573-2606`; averaged estimate, constants independent of depth/volume, explicitly “no joining-scale conditional insertion norm is asserted here” per `SMITH_SECTIONS7_11.md` line 41) and the global-spectator form `s06:lem:spectator` (`sec06.tex:2748-2760`). Scalar short-distance law `s06:thm:scalar` does not use (I1). The OPE theorem `s06:thm:ope` and finite-order matching `s06:prop:matching` use (I1).

**Assessment.**
- **From Smith estimates:** `OPEN` - explicitly not implied; no other Smith estimate supplies the history-weighted local-norm conditional expectation. (The averaging/tower property gap is structural: the original persistent component mass is not transferable to a normalized function.)
- **From an external claim 2026:** an external claim formally claims OPE existence/bounds in its own construction: separated/nested OPE, coefficient laws, flat/nested coefficient comparison, spectator remainders (public October `ope`, combined `SourceConclusions`, November `CoefficientLaws`/`PowerTreeExpansion`; assessment §7.5). But the statement-fidelity audit R25/R28 records: bounded separated/nested expansion with filtration labels, not equality to perturbative/Feynman coefficients, no convergent series/contact algebra, **OPE coefficients' subsequence independence not proved**, T2/T3 OPE formulations alignment unproved, witness not identified with combined target beyond its own theorem; November perturbative matching is formal-only with human validation pending and ghost-box evaluator equality unproved (R26). Most importantly, it does **not** prove Smith's (I1) nor Smith's OPE theorem for Smith's dictionary/source classes; the two constructions/schemes are not proved equivalent.
- **Verdict:** `OPEN` in Smith; `PROVED-CONDITIONAL` only on (I1) for Theorem 1.1(c) OPE; formal an external claim OPE is an alternative project-definition claim, not a discharge and not a prize-eligible proof.

---

### 1.3 (I2): increment-birth bound (IB) and the Ward/stress input

**QUOTE (Smith `sec07.tex:2098-2110`, Prop. `s07:prop:FT`; PDF Prop. 8.35):**
> “Assume \textup{(SD)} and \textup{(LF)}, and let `h≥h_F`. Assume also the following increment-birth bound on the marked law, the input (I2) of Theorem~\ref{thm:main}:
> `|Cov_{μ_a}(F_π,D_j)| ≤ C_{π,η} ‖χ_{C^3}‖ L^{(1+η)(j−N)} ‖I_j‖_j / ‖χ‖_∞,  0≤j<N`.
> We write it \textup{(IB)}; at `χ=0` read it by linearity. Then Condition \textup{(FT)} of Definition~\ref{s07:def:FT} holds.”

**QUOTE (Smith `sec07.tex:2462-2468`, Remark `s07:rem:IB`; PDF Remark after Prop. 8.35):**
> “What a proof needs is the operator product expansion of the residual `R_ν` against the frame fields with its coincident subtractions, the analogue of Theorem~\ref{s06:thm:ope} for that pair: the channels of dimension at most 5 identified with the low parts and the higher channels bounded with their singularities, equivalently a bound `C_π a^{−σ}(1+\log(1/a))^Q` with some `σ<2` on the connected pairing of `a^4∑_x χ(ax)a^{−7}R_ν(x)` with the probe after the removal of its dimension-`≤5` channels, since the insertion carries `a^2`. **This is not proved here: the dictionary of Theorem~\ref{s06:thm:ope} is closed under lower mixing with admissible components and does not contain `R_ν`, and that theorem itself takes the input (I1).**”

**What Smith does prove:** `s07:thm:producer` (high-coefficient bounds `‖I_j‖_j`, `‖I_N‖_N ≤ C_ω a^ω‖χ‖_∞`), `(SD)` (`s07:prop:SD`), `(CAL)` (`s07:prop:CAL`), `(LF)` (`s07:prop:LF`). `(FT)` is proved only assuming `(IB)`. `thm:ward` (Theorem 8.46: stress tensor, Ward identity, conservation, normalization, nontriviality, lattice approximation) explicitly assumes `(I2)` via Prop. 8.35.

**Dependency beyond the stress tensor (PROVED by source-line reading):** Smith's OS E1 proof (`sec10.tex:194-198`) cites Theorem 9.21(ii); the proof of Theorem 9.21(ii) (`sec08.tex:1096-1105`) uses “The twisted identity. By \ref{s08:F3} and Theorem~\ref{s08:annulus} …” and then `F3` (`sec08.tex:959-966`), which is the stress-tensor Ward identity of Theorem 8.46. Hence **E1 (scalar sector, noncoincident tests) and Wightman reconstruction theorem 11.5 depend on (I2)** as well as Hypothesis 10.16. This matches Smith's Remark 1.3(ii) table (`SMITH_AUDIT.md` lines 182-200): row 4 (Theorem 1.2(a),(b)) uses Hypothesis 10.16 plus `(SD),(LF),(FT),(CAL)`, hence `(I2)`. (E4 coordinate clustering uses only Hypothesis 10.16, not (I2).)

**Assessment.**
- **From Smith estimates:** `OPEN` - explicitly not proved; no bound on the residual `R_ν` OPE/coincident subtractions; dictionary not closed under `R_ν`; `s07:thm:producer` does not give `(IB)`. The only structural reduction: `(I1)`-style OPE/conditional-insertion bound for a dictionary extended by `R_ν` and its coincident subtractions `⇒ (I2)` (`PROVED` as a reduction, not a proof of the missing estimate).
- **From an external claim 2026:** an external claim formally claims a conserved symmetric rank-2 stress tensor in degree-4 field space, normalized by translation Ward, with translation Ward identity for every central field/phase, rotation covariance/Ward in source/November target, and leading trace anomaly (assessment §7; the statement-fidelity audit R23/R27 etc.). But: it is its own formal stress tensor in its own RG/field construction, not Smith's `T_{μν} = xA+yδD+zδS` or Smith's `(IB)`; the combined target explicitly excludes contact/dilation Ward identities and improvement uniqueness (`AcceptanceSpec.lean:18-20`, quoted in fidelity audit); SourceConclusions bundling does not independently validate source definitions; human line-by-line validation absent. It does **not** prove (I2), and does not prove F3/canonical contact for Smith's scalar field `S`.
- **Verdict:** `OPEN` in Smith; `PROVED-CONDITIONAL` only on (I2) for (FT), Theorem 8.46, Theorem 1.1(d), and (through F3) E1/Wightman; formal an external claim Ward/stress is an alternative project-definition claim, not a discharge.

---

### 1.4 OS E1 (Euclidean covariance) and E4 (clustering)

**QUOTE (Smith `sec10.tex:103-151`, Prop. `s10:os-axioms`; PDF Prop. 11.2; checked in `SMITH_SECTIONS7_11.md` lines 239-242):**
- Unconditional along the extraction: (E0′) tempered distributions with `|S_n(F)| ≤ e^B (n!)^{11} Q_{sn}(F)` (`s=31` for lists of marks); (E2) reflection positivity; (E3) symmetry; (i) translations and hypercubic `B_4` covariance; (ii) derivatives and contacts inherited from cutoff.
- Then the text says: **“Assume Hypothesis~\ref{hyp:terminal}, with a rate `m>0` as in Theorem~\ref{thm:main-gap}. Then in addition:”**
  - **(E1)** “For every list of fields of `D_0`, every `F∈S_{n,≠}`, every `y∈R^4` and every `R∈O(4)`, `S_n(τ_y(R·F))=S_n(F)`.”
  - **(E4)** “For all words `A,B∈A_+` and every spatial coordinate direction `e=±e_i`, `i=1,2,3`, `S(A·τ_{λe}B)→S(A)S(B)` as `λ→∞`, and the difference is `O(e^{−mλ})`.”

**Dependencies in Smith's proof:**
- E1 (`sec10.tex:194-198`) is `thm:euclidean(ii)`. Theorem 9.21 (`sec08.tex:981-1029`) says Hyp. 10.16 enters `(ii)-(iv)` “only through [F4]” (the gap on scalar sector), but the proof of `(ii)` further uses `F3` (Ward/twisted identity) to establish canonical scalar contact; `F3` is Theorem 8.46, hence requires **I2**. So E1 needs **E + I2** (and only on scalar sector `D_0`, only on `S_{n,≠}`, i.e. tests vanishing with all derivatives on coincidence diagonals; no contact/collision extension, no frame/20 components).
- E4 (`sec10.tex:200-211`) uses `thm:mass-gap(iii)` for coordinate direction `e`; `thm:mass-gap` (`sec09.tex:4803 ff.`) assumes Hyp. 10.16. So E4 coordinate-direction with rate `O(e^{-mλ})` needs **E only** (plus translation invariance). Non-coordinate/all-direction assertions / arbitrary word translates in Theorem 1.2(d) use rotation covariance or weaker rates; still conditional on Hyp. 10.16 (and all-direction statements can use E1, hence I2 per Remark 1.3(ii) table).
- Nonscalar frame E1: Theorem 9.21(iii) explicitly assumes additional `(SD)` for lists with two frame insertions and scalar spectators, Ward identity on lists of one frame insertion + copies of `S`, and `(AN)`; these are not proved by Smith (Ward on frame lists is outside Theorem 8.46's scalar-sector probes; `sec07.tex:540-544` scope restriction). So full-field E1 is `OPEN`/extra-hypothesis even given E and I2.

**an external claim 2026 status:**
- Assessment: phase decomposition; **each component `S^ξ` satisfies submission's variants of OS axioms including clustering**; via OS reconstruction each component gives Wightman theory report (translation spectrum, positive energy, vacuum uniqueness per component, common domain/cyclic, Poincaré covariance, local commutativity, analytic continuation, faithfulness) - `EXISTENCE_AUDIT.md` §1.3 D.
- Independent OS bridge (DMY) covers **only** the selected centered stress-trace scalar hierarchy on `ZeroDiagonalSchwartz` tests: E0-E4 plus arity-linear E0′ (`EXISTENCE_AUDIT.md` §1.3 D, §1.4; the statement-fidelity audit R18, A1). It is not an all-field OS interface, sees no contact terms, and does not establish unrestricted Euclidean test spaces.
- Component clustering is qualitative/per-component; **no mass gap/uniform exponential clustering/spectral gap** is proved; **mixed-theory clustering is not proved**; unique vacuum of mixed theory is not proved (`EXISTENCE_AUDIT.md` §§1.2,2.1-2.2; the statement-fidelity audit R18/R19/R24/R30). So an external claim formally gives at most a qualitative E4-fragment per component and E1-fragment in project OS definitions / Poincaré covariance of reconstructed component; not Smith's exponential E4 with `m>0`, not all-field standard E1, and not mixed E4.

**Verdict:** E1/E4 are **not proved unconditionally by Smith estimates**. Exact Smith reductions: `E ⇒ E4_coord` (`PROVED-CONDITIONAL` on E); `E + I2 ⇒ E1_scalar` (`PROVED-CONDITIONAL` on E, I2); nonscalar E1 needs `E + I2 +` extra `(SD two-frame)/(Ward frame lists)/(AN)` (`OPEN`). an external claim supplies formal per-phase/project-definition fragments only; standard/human/all-field/exponential/mixed versions remain genuinely `OPEN` and `RED FLAG` if cited as Clay-grade.

---

### 1.5 Wightman fields

**QUOTE (Smith `sec10.tex:221-242`, Prop. `s10:os-space`; PDF Prop. 11.3):** from E0,E2,E3, translation invariance alone, `H, P_i` exist: `H` is the completion of `A_+/N` under `⟨P,Q⟩=S(ΘP·Q)`, separable, `Ω=[1]`, semigroup `e^{-tH}` with `H≥0`, spatial translations unitary with commuting self-adjoint generators `P_i` commuting with `H`, annihilating `Ω`. No Wightman fields here.

**QUOTE (Smith `sec10.tex:446-471`, Theorem `s10:reconstruction-thm`; PDF Theorem 11.5):**
> “**Assume Hypothesis~\ref{hyp:terminal}, with a rate `m>0` as in Theorem~\ref{thm:main-gap}.** There are a strongly continuous unitary representation `U` of the universal covering group of the restricted Poincaré group on `H_0` and, for each `O∈D_0`, an operator-valued tempered distribution `O(x)` on `H_0`, defined on a common dense invariant domain `D∋Ω`, such that the Wightman axioms \cite{SW64} hold: Poincaré covariance, `O` transforming by the finite-dimensional representation of `SL(2,C)` determined by the tensor law `τ_O`; locality …; the spectrum condition; cyclicity of `Ω` for the polynomials in the smeared fields; and invariance of `Ω`, which is the unique translation-invariant vector of `H_0` up to scalars. The Wightman functions are the analytically continued Schwinger distributions of the fields of `D_0` …”

**QUOTE (Smith `sec10.tex:581-583`):**
> “This proves neither a restriction across spatial coincidences nor the existence of individual sharp-time operator fields.”

**Dependencies:** `D_0` = scalar sector only (`O_s` and derivative fields of all orders); `H_0` = closure of classes of rotation-covariant words (`A_+^rot`); theorem assumes Hyp. 10.16, and its OS reconstruction uses E1 (`s10:os-axioms(E1)`) which needs I2 via F3, plus E0′/E2/E3 from the existence chain. So `E + I2 (+ existence chain) ⇒ scalar-sector Wightman theory on H_0` (`PROVED-CONDITIONAL`). No nonscalar frame/stress Wightman fields, no sharp-time operator fields, no restriction across spatial coincidences.

**an external claim 2026 status:** Formal Wightman reconstruction per component phase: October public target `Reconstructed` gives selected-phase Wightman structure; combined/source and November per group report give every-phase reconstruction; axioms report plus analytic continuation/faithfulness (`EXISTENCE_AUDIT.md` §§1.2-1.4; the statement-fidelity audit T1-T4, R16-R19). Limitations:
- project-local PVM-based encoding not formally matched to Streater-Wightman; joint temperedness of n-point Wightman distributions not explicit (fidelity R16);
- independent OS bridge scalar centered stress-trace only on zero-diagonal tests (R18); no independent all-field OS/contact test-space interface;
- component vacuum uniqueness only; mixed theory “not proven to have a unique vacuum state” (`EXISTENCE_AUDIT.md` line 93);
- no mass gap; no sharp-time field/restriction across spatial coincidences stated for Smith either; human proof not fully understood / final assessment pending (`EXISTENCE_AUDIT.md` lines 14, 119).

**Verdict:** Smith's Wightman theorem is `PROVED-CONDITIONAL` on **E + I2** (scalar sector `D_0` only); unconditionally `OPEN`. an external claim formally supplies per-phase Wightman reconstruction at bespoke project-definition level (not prize-eligible standard-form all-field human theorem; mixed vacuum/gap open). It does not prove Smith's Theorem 11.5 or close the standard-form gap.

---

## 2. Decisive reduction table

| Target | Smith conditional route (what is actually proved) | Exact missing/open inputs | an external claim 2026 formal alternative? | Verdict |
|---|---|---|---|---|
| UV stability / existence chain | Thm 4.8(i)-(iv) shooting/containment from (B1)-(B3) + §4.5; Prop 4.30 gives (2.6)-(2.9)+summation if `β_B>0` and smallness | `β_B>0` statement fix/print; **Remark 4.7 print reading**; (B5)/(B6) readings; §4.5 one-loop chain; later §§5-10 named inputs | Own RG map proves UV convergence/slope for its family formally; does not prove Balaban (B4)/Smith Prop 4.30; different scheme/sequence | `PROOF SKETCH WITH GAPS` / source-check `OPEN`; `β_B>0` `PROVED-CONDITIONAL` on print |
| Theorem 1.1(c) OPE | Thm 7.43 + matching conditional on (I1) | **(I1)** joining-scale history-weighted local-norm conditional expectation | Formal separated/nested OPE/coefficient laws in own construction; no Smith (I1), no subsequence independence, no perturbative comparison/human validation | `OPEN` in Smith; formal alternative only |
| Theorem 1.1(d) stress/Ward | Thm 8.46 via (FT) conditional on (I2) | **(I2)** IB: OPE of `R_ν` vs frame with coincident subtractions + dictionary extension; uses (I1)-type input | Formal conserved stress + translation/rotation Ward per phase in own construction; no Smith (I2)/F3; contact/dilation Ward/improvement excluded | `OPEN` in Smith; formal alternative only |
| E4 (clustering, coordinate dirs, rate `m>0`) | Prop 11.2 E4 via Thm 10.88(iii) under Hyp 10.16 | **E** (Hyp 10.16: terminal clustering/mass-gap seed); no I1/I2 needed for coordinate E4 | Per-component qualitative clustering formal; no mass gap/rate, no mixed clustering | `E ⇒ E4_coord` PROVED-CONDITIONAL; unconditionally `OPEN` |
| E1 (Euclidean O(4), scalar sector, noncoincident tests) | Prop 11.2 E1 via Thm 9.21(ii); proof uses F3/Ward canonical contact | **E + I2**; scalar sector `D_0`, tests `S_{n,≠}` only | Formal per-phase Poincaré/rotation covariance + scalar diagonal-flat OS bridge; no standard all-field/unrestricted-test OS | ``E+I2 ⇒ E1_scalar`` PROVED-CONDITIONAL; unconditionally `OPEN` |
| Nonscalar/frame E1 | Thm 9.21(iii) conditional | `E + I2 +` (SD on two-frame lists) + Ward on frame lists + (AN); Ward on frame lists not proved | Formal rotation covariance of stress per phase in own construction; bespoke, no standard match | `OPEN` (extra hypotheses) |
| Wightman fields | Thm 11.5 conditional; scalar sector `D_0`, on `H_0` | **E + I2** (+ E0′/E2/E3 from existence chain); scalar only; no sharp-time fields/spatial-coincidence restriction | Formal per-phase report project-local reconstruction; not Streater-Wightman-matched, scalar-only independent OS, mixed vacuum/gap open | `OPEN` standard/human; Smith conditional; an external claim formal per-phase only |

**Dependency edges checked (PROVED as logic/line reading, not proof of premises):**
```
Thm 4.8(ii) band + β_B>0 + Remark-4.7-reading -> Prop 4.30 comparisons -> Thm 4.8(v) UV stability
(I1) -> Thm 7.43 OPE -> Thm 1.1(c)
(I1) for extended dictionary incl. R_ν + coincident-subtraction bound -> (I2) [reduction only]
(I2) -> (FT) -> Thm 8.46 Ward/stress (F3) -> Thm 1.1(d)
E -> Thm 10.88(iii) -> E4 coordinate-direction (Prop 11.2)
E + I2 (F3 canonical contact) -> Thm 9.21(ii) -> E1 scalar (Prop 11.2)
E + I2 + E1 + E0'/E2/E3 -> Thm 11.5 Wightman on H_0 (scalar D_0)
E + I2 + (SD two-frame) + Ward(frame lists) + (AN) -> Thm 9.21(iii) nonscalar frame E1 [assumptions not proved]
```
No edge from an external claim's formal theorem to any Smith-specific premise (`Remark 4.7`, `β_B`, `(I1)`, `(I2)`, Smith E1/E4/Wightman) is proved; the constructions/schemes/targets are not shown equivalent (fidelity audit: T1-T4 not equivalent, group combined target not equivalent to public targets).

---

## 3. What can be proved from where - explicit answers

1. **From Smith estimates alone:**
   - `PROVED` (conditional on earlier Smith chain): scalar short-distance law without (I1); `(SD)`, `(CAL)`, `(LF)`; high-coefficient producer bound; deterministic OS space `H,H≥0,P_i`; E0′, E2, E3, translations/`B_4`; nontriviality/finiteness of mass under Hyp 10.16; dyadic/seed consumer chain (outside existence half).
   - `PROVED-CONDITIONAL` on their premises: `Prop 4.30` comparison/summation properties from Thm 4.8(ii)+`β_B>0`; `(I2) ⇒ (FT) ⇒ Thm 8.46`; `(I1) ⇒ Thm 7.43`; `E ⇒ E4_coord`; `E+I2 ⇒ E1_scalar`; `E+I2+E1 ⇒ Thm 11.5` scalar Wightman.
   - **Not provable from Smith estimates:** `β_B>0` (assumed), Remark 4.7 source reading, `(I1)`, `(I2)`, `E`, standard all-field E1, exponential E4 without E, nonscalar E1.
2. **From an external claim 2026 existence results:**
   - **Formally (within project definitions, machine-checked/statement-audited):** UV convergence along its constructed spacing/coupling sequence; subsequential infinite-volume limit + phase decomposition; per-component Wightman report (all phases per Nov/source report; selected phase Oct public); component OS including clustering (independent bridge only scalar centered stress-trace on zero-diagonal tests); stress tensor + translation (and rotation in source/Nov) Ward; OPE coefficient/remainder bounds and nested/tree laws; nontriviality/trace-anomaly leading law.
   - **Not provable by citing an external claim as a black box for Smith's/prize needs:** `β_B>0`; Remark 4.7; Smith `(I1)`; Smith `(I2)`; Smith F3/E1 scalar-sector O(4) covariance; Smith exponential E4 with rate `m>0`; Smith scalar-sector Wightman theorem on `H_0`; standard-form all-field OS/Wightman on unrestricted tests/contacts; mixed clustering; unique mixed vacuum; mass gap; uniqueness of infinite-volume limit; subsequence independence of OPE coefficients/running coupling/selected theories; conventional-scheme perturbative matching. The committee's own judgment: “It does not prove that the infinite-volume limit is unique or that there is a mass gap”; “We do not claim to fully understand the proof yet”; final human assessment pending (`EXISTENCE_AUDIT.md`).
3. **Combining both:** No proved bridge identifies the external claim Wilson family/RG map with Smith's `β_N(h)`/Balaban trajectory, nor an external claim's fields/OPE/stress/OS hierarchy with Smith's dictionary `D`, `S`, `T`, or `A_+`; no equivalence of October/November public/combined targets is proved (the statement-fidelity audit R4). Therefore the 2026 an external claim result cannot be used to discharge Smith's named inputs or E1/E4/Wightman conditions, and Smith's estimates cannot upgrade an external claim's formal project-definition claims to standard/human proofs. The existence-half gaps remain open in the human/prize sense; only the formal existence-half alternative exists.

---

## 4. Genuine open gaps and red flags

### 4.1 Genuinely OPEN (human/standard-form; no fabricated closure)
- **Source/print verification:** Remark 4.7 reading (CMP 119 proof uses only (2.6)-(2.9)+summation+smallness, not literal lower half (0.31) on last `n_0` steps; finite exponent list; p.246 vs 248) and `β_B>0` print check/statement lock.
- **Named analytic inputs in Smith:** `(I1)` (joining-scale local-norm), `(I2)` (IB/Ward increment birth), `E` (Hypothesis 10.16/fixed-box seed; IR/crossover/mass gap).
- **OS/Euclidean/Wightman in standard form:** all-field E1 on unrestricted tests/contacts; exponential E4 at rate `m>0`; mixed-theory clustering/unique vacuum; standard all-field Wightman reconstruction matched to Streater-Wightman (joint temperedness, analytic continuation, cyclicity, vacuum uniqueness) for all fields; nonscalar frame covariance (needs extra `SD`/Ward/AN).
- **an external claim/Smith global:** mass gap, full infinite-volume uniqueness/full convergence, subsequence independence, contact-extension uniqueness/full OS positivity, all-orders perturbative matching human validation, canonical field-content/QFT identification (an external claim linear Maxwell-shell iso is not canonical QFT).
- **Other named existence-chain inputs:** (B5)/(B6) readings (Lemmas 4.5, 4.6, 4.34), §4.5 one-loop chain verification, Remarks 4.2-4.4/4.6 readings; literal L10 second-order flow problem remains OPEN in published record.

### 4.2 Status upgrades / exact reductions that are legitimate
- **`β_B>0`:** `PROVED-CONDITIONAL` on printed CMP 119 p.255 (2.6)/LF2 p.389 (secondary transcription); add `0<β_B` to Smith's B4/Lean `B4C` and fix `β_B` before `γ`. Do not call it an independent new mathematical hypothesis once print-verified.
- **UV-transfer:** `PROOF SKETCH WITH GAPS`; conditional on print verification, Smith Prop. 4.30 + Thm 4.8(ii) supplies the properties CMP 119's proof uses. This is a source-reading lemma, not an analytic theorem provable from an external claim/Smith estimates alone.
- **Reduction family:** `E ⇒ E4_coord`; `E + I2 ⇒ E1_scalar`; `E + I2 + E1 ⇒ Wightman_scalar`; `(I1)+extended OPE(R_ν)+coincident subtractions ⇒ I2`. These are legitimate `PROVED` dependency reductions; they do not reduce the number of open premises except that `(I2)` is localized to a specific OPE estimate for `R_ν`.

### 4.3 RED FLAGS
- **RED FLAG:** Citing the external claim formal existence result as a discharge of Smith's `(I1)`, `(I2)`, Remark 4.7, `β_B>0`, E1/E4/Wightman, or as a prize-eligible human proof. Different construction/scheme, bespoke definitions, independent OS scalar-only, no human line-by-line audit, no mass gap/uniqueness.
- **RED FLAG:** Claiming Smith's OS E1/E4/Wightman are “proved” without Hypothesis 10.16. E1 additionally needs `(I2)` via F3; nonscalar E1 needs extra unproved hypotheses; Wightman only scalar sector `D_0`, no sharp-time fields/spatial coincidences.
- **RED FLAG:** Keeping `0≤β_B` in B4/Lean and then claiming Prop. 4.30/Thm 4.8(v): with `β_B=0`, `D'γ^2≤0` fails for every `γ>0`. `β_B>0` must be added with the printed citation (subject to print check).
- **RED FLAG:** Treating (I1)/(I2) as routine compactness/technicalities. Smith explicitly says averaged localization does not imply (I1), and (I2) needs the OPE of `R_ν` which is not in the closed dictionary and whose analogue theorem needs (I1).
- **RED FLAG:** Reading an external claim's component E4 as Smith's exponential E4 or as a mass gap. an external claim proves no spectral gap/uniform exponential clustering; component clustering is qualitative; mixed clustering and unique mixed vacuum are open.
- **RED FLAG:** Subsequential infinite-volume limit only (`Theorem 5.1` compactness); no uniqueness across volume subsequences/component theories; Jaffe-Witten's compactness caveat remains.

---

## 5. Local checks

- `check_quotes.py` (pure Python stdlib, read-only) checks 23 quote/keyword locators against Smith TeX and shared audit docs; all PASS (`checks.log`).
- No quantitative constants were newly asserted; no new proof of `(I1)`, `(I2)`, `E`, E1, E4, or Wightman fields is claimed. Only exact quote locators and elementary dependency edges are audited.
- **Inputs consulted:** `research/SMITH_SECTIONS7_11.md`, `SMITH_AUDIT.md`, `EXISTENCE_AUDIT.md`, the statement-fidelity audit, `GAP_SPEC.md`, `L10_STATUS.md`, `SMITH_RG_CLOSURE_ROUND2.md`, `SMITH_EXISTENCE_SLICE2.md`; `RESULTS.md`; Smith TeX `sec03.tex`, `sec06.tex`, `sec07.tex`, `sec08.tex`, `sec09.tex`, `sec10.tex` under `[internal archive]`. No files outside `[internal archive]` were modified.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
