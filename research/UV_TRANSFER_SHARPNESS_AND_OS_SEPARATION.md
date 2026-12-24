# P2 Independent Audit: Exact Feasibility of the UV-Transfer Comparison System, Sharp Window Threshold, and Constructive OS/Density Counterexamples

**Role:** Campaign C18, Proof/Breach 2, independent second method · **Date:** 2026-12-23
**Deliverables:** this `REPORT.md`; `checks.py` (pure Python 3 stdlib, exact `Fraction` arithmetic except no floats) → `checks.log` (**62 PASS / 0 FAIL**).

**Labels (strict):** `PROVED` = complete elementary/exact-arithmetic argument done and checked here; `PROVED-CONDITIONAL` = follows from explicitly named open hypotheses; `PROOF SKETCH WITH GAPS`; `QUOTE` = source text/equation with locator; `COUNTEREXAMPLE` = explicit model refuting a proposed implication (never an actual-Wilson counterexample unless stated); `NUMERICAL`; `OPEN`.

---

## 0. Bottom line (verdict card)

1. **Actual 4D SU(2) Wilson status unchanged: `OPEN`.** Nothing here proves or refutes the actual Wilson `E` (Hypothesis 10.16 / mass gap), `(I1)`, `(I2)`, all-field `E1/E4`, Wightman reconstruction, uniqueness or Clay. All four results below are exact algebra/kinematic theorems about the UV-transfer inequalities and explicit continuum/lattice counterexample models; none is a breakthrough actual-Wilson claim.
2. **Theorem 1 (`PROVED`, exact algebra): complete feasible set of Smith's Prop. 4.30 system (4.28).** With `t = γ²`, `R1(β)=β(2+β)=(1+β)²−1`, `R2(β)=R1(β)/(1+β)²=1−(1+β)^{-2}`, and `C_κ = 2^{κ/2+1}/(A_L(κ−2))` the three comparisons are `D′t ≤ R1(β_B)`, `2Et ≤ R2(β_B)`, `(t+C_κ)t² ≤ θ_B`. For every fixed `β_B > 0` the feasible set is the nonempty interval `(0, t_max(β_B)]` with
   `t_max(β_B) = min{ R1(β_B)/D′, R2(β_B)/(2E), t_θ }`, where `t_θ > 0` is the unique positive root of `(t+C_κ)t² = θ_B`; for `β_B = 0` it is empty. `R1,R2` are strictly increasing, so `t_max(β_B)` is nondecreasing, strictly increasing until capped by `t_θ`. The algebra alone permits every `β_B > 0` (e.g. `β_B=1` is feasible); the upper cut `β_B ≤ 1/7` is Balaban's printed output (CRE p.255 / LF2 p.389), not a consequence of (4.28). Exact rational certificates: for `D′=7/2, E=1, A_L=1, κ_*=8, θ_B=1/32, β_B=1/7`, `γ=1/4` works (`t=1/16`), `t_θ ∈ (19/250,77/1000)`, and `t=1/16` also works at `β_B=1/10,1/1000,10^{-6}` with explicit rational `t` in `checks.log`.
3. **Theorem 1b (`COUNTEREXAMPLE`, formal order): displayed §4.1 constraints alone do not imply (4.28) for any `β_B ≤ 1/7`.** If `γ` is fixed before `β_B`, take `0<γ≤e^{-10}` and `E = 1/(4γ²)`; then the displayed §4.1 condition `4Eγ² ≤ 1` is an equality, yet `2Eγ² = 1/2 > 15/64 = R2(1/7)`, so no `β_B∈(0,1/7]` can satisfy the second inequality of (4.28). Exact rational instance: `γ=1/40000`, `E=4·10⁸`, `D′=1`, `A_L=1`, `C_1=10^{-30}` satisfies all displayed §4.1 inequalities but fails (4.28) for every `0<β_B≤1/7`. This proves the `β_B`-before-`γ` repair (or including (4.28) in §4.1) is logically load-bearing, not cosmetic wording.
4. **Theorem 2 (`PROVED`, sharp threshold): `n_0 = ceil(8E/A_L)` and the `1/4` constant in the third bound of (4.31) are optimal.** For every `A_L,E>0` and every integer `m < 8E/A_L`, the admitted band sequence with increments `B_1=A_L/2−2E`, `B_2=…=B_m=A_L/2`, terminal `u_N=h≥γ^{-2}+2E`, satisfies all band/increment constraints and `u_j≥γ^{-2}`, yet fails the third bound `u_0 ≥ h + (A_L/4)m`. At `m=n_0` with `8E/A_L` integral, equality is attained. Full Prop.-4.30-compatible rational witness (`A_L=E=1, β_B=1/7, D′=7/2, κ_*=8, C_8=16/3, θ_B=1/32, γ=1/4, h=18, N=7`): `u=[39/2,21,41/2,20,39/2,19,37/2,18]`; all (4.28), band, admitted, pairwise comparison and power-sum inequalities hold, while at `m=7=n_0−1`, `u_0=39/2 < h+7/4=79/4`. **Erratum/refinement to a prior report:** its "sharp window witness" (`A_L=E=1, D′=7/2, γ=1/2`) has `D′γ²=7/8>15/49=R1(1/7)` and is not Prop.-4.30-feasible; our witness fixes this with `γ=1/4,h=18,θ_B=1/32`.
5. **Theorem 3 (`PROVED` model counterexample; LF2 density scope no-go).** The LF2 p.356 two-sided density envelope `e^{-E_-|T|} ≤ ρ_k ≤ e^{E_+|T|}` with constants `E_±` independent of `k,T_η,U_k` (`QUOTE` verified OCR: "with the constants £ _ , E+ independent of fe, Tη, U k") carries **zero** IR/clustering/gap/finite-size-defect information. On any `2N`-site torus with product reference measure `μ` on `σ_x∈{±1}` and any `0<ε<1`, `f_N=∏_{i=1}^N(1+ε σ_{x_i}σ_{y_i})` satisfies `∫f_N dμ=1`, `(1−ε)^N ≤ f_N ≤ (1+ε)^N`, i.e. the LF2 envelope with `E_+=(1/2)log(1+ε)`, `E_-=(1/2)log(1/(1−ε))` (independent of `N`), yet the distant pairs keep `E_ν[σ_{x_i}σ_{y_i}]=ε` for every separation and `ε` can be arbitrarily small. Hence no mass gap, exponential clustering, or volume-uniform finite-size defect can be derived from the density envelope alone.
6. **Theorem 4 (`PROVED` continuum Gaussian constructions; OS-transfer separation).** Let `μ_j` (`j=0,1,2,3`) be the centered Gaussian Euclidean field on `R⁴` with momentum covariance `Ĝ_j(p)=1/(1+4p_j²+Σ_{i≠j}p_i²)` and `μ = (1/4)Σ_j μ_j`. Then `μ` satisfies temperedness, reflection positivity `E2` (each positive even spectral density gives a positive half-space kernel; convex mixtures preserve RP), permutation symmetry `E3`, translations, hyperoctahedral `B4` covariance (all 384 signed permutations, checked exact), a positive mass gap `E`, and exponential clustering `E4` in all directions, **but violates `E1` (O(4) covariance)**: `Ĝ(1,0,0,0)=17/40 ≠ 4/11=Ĝ(1/2,1/2,1/2,1/2)` at equal `|p|=1` (difference `27/440`). Conversely the isotropic massless Gaussian satisfies `E1,E2,E3`, translations and `B4` covariance, but fails `E4`/`E` (`G_0(x)=1/(4π²|x|²)`). Positive bridge: `E1 + E4_coord ⇒ E4` in all directions by rotation. Consequences: `E +` Smith Thm 1.1(a) unconditional items does **not** imply `E1`; `(I2)`/F3 (or another extra input) is genuinely load-bearing for `E1_scalar`, while `E4`/`E` is not implied by `E1 + E2 + E3 +` translation + `B4`. This strengthens a prior report's anisotropic single Gaussian example (which breaks `B4`) to a `B4`-covariant, reflection-positive one.
7. **Independent print-lock/source audit (read-only, `QUOTE`/file scan).** Smith `sec03.tex` still has `β_B∈(0,1/7]` at line 2673, `κ_*>6` at line 2674 (CRE p.263 OCR says `κ0 ≥ 7`), `γ` fixed at line 607 before `β_B`; `(4.28)` is at lines 2681-2685; `n_0=ceil(8E/A_L)` at 2697. Exact literal token scan `0 ≤ βB` finds **13 lines in 11 Lean files** (`BalabanB4.lean:80`, `Extensive1.lean:339`, `UVStability.lean:71,179,262`, `GEOx_5.lean:136`, `GEOx_6.lean:117`, `GEOx_8.lean:47`, `GEOy_3.lean:61`, `Admission2.lean:369`, `RUNx_1.lean:361`, `TLw_2.lean:186`, `TrajectoryVI.lean:517`), plus `0 ≤ c.βB` at `Main10_1.lean:93` (matches a prior report's ≥12 sites). Patch list of §6 is unchanged and not applied here.

---

## 1. Exact source anchors read here (`QUOTE`/file locators)

- Smith TeX (`sec03.tex`, SHA-256 `513bc045c7911986…`, 238,451 bytes): lines 607-611 `s03:eq:gamma`; 558-598 `s03:rem:B4coupling`; 2495-2503 `s03:lem:band` (`1/2 A_L(n−k)−2E ≤ u_k−u_n ≤ 3/2 A_L(n−k)+2E`, `|B_{k+1}|≤D′`); 2579-2586 `s03:prop:powers`; 2673-2677 `β_B∈(0,1/7]`, `κ_*>6`, `C_ν=2^{ν/2+1}/(A_L(ν−2))`; 2679-2707 `s03:prop:uv` with (4.28) at 2681-2685, (4.29) at 2689-2692, (4.30) at 2693-2695, (4.31) at 2698-2702; 2709-2730 proof; 2495-2517 window band proof.
- Smith Theorem 1.1(a) (`sec01.tex:79-178`): states `E0′, E2, E3`, translations, `B4` covariance; **no E1, no E4**. `sec10.tex:103-151` adds E1/E4 only under Hypothesis 10.16 with `m>0`; `sec08.tex:981-1137` `thm:euclidean(ii)` uses `F3` (hence `(I2)`) and `F4/E`, `(iii)` needs extra two-frame `(SD)`, frame Ward, `(AN)`.
- Balaban OCR (`lfr2.txt`, SHA-256 `044e9ec65a7402f0…`, 96,002 bytes): p.356 immediately after (0.1): `with the constants £ _ , E+ independent of fe, Tη, U k.`; literal `0.31` occurs once (intro p.355). CRE p.255 `β0>0 can be chosen arbitrarily small`, p.263 `κo^7`; LF2 p.389 `take β0 = 1/7` (inherited primary locators, re-verified counts/snippets here; OCR only, not human page images).
- Prior work reconciled: A prior report (122 PASS), prior reports, a prior report; Smith Prop. 4.30 algebra independently reproduced here from the TeX formulas, not copied from a prior report's script.

---

## 2. Theorem 1 - Complete feasible set of the UV-transfer comparison system (`PROVED`)

Write `t=γ²>0`, `β=β_B`, `D′=D>0`, `E>0`, `A=A_L>0`, `κ=κ_*>2`, `C=C_κ=2^{κ/2+1}/(A(κ−2))>0`. Smith's (4.28) is:

```
D t ≤ R1(β) := (1+β)^2 − 1 = β(2+β),
2E t ≤ R2(β) := 1 − (1+β)^{-2} = R1(β)/(1+β)^2,
(t + C) t^2 ≤ θ_B.
```

**Proof.** (i) For `β>0`, `R1,R2>0`; for `β=0`, `R1=R2=0`, so no `t>0` satisfies either first or second inequality. (ii) `h(t)=(t+C)t²` is continuous and strictly increasing on `(0,∞)` (`h′(t)=t(3t+2C)>0`) with `h(0)=0, h(∞)=∞`; hence `h(t)≤θ_B ⇔ 0<t≤t_θ := h^{-1}(θ_B)`, unique positive root. (iii) Intersecting the three intervals gives `(0, t_max(β)]`, `t_max=min{R1/D, R2/(2E), t_θ}>0` for every `β>0`. (iv) `R1′(β)=2(1+β)>0`, `R2′(β)=2/(1+β)^3>0`; hence `min{R1/D,R2/(2E)}` strictly increases, and `t_max` is nondecreasing (strict until the cap `t_θ`). (v) No inequality contains an upper bound on `β`; `β=1` is feasible (`t=1/100` for `D=7/2,E=1,C=16/3,θ=1/32`, checked). `β≤1/7` is an independent Balaban output. (vi) For the RHS `(1+β)²−1` at `β=1/7`: `64/49−1=15/49`; `R2(1/7)=1−49/64=15/64`. Exact certificates in `checks.log` §A.

**Exact rational certificate at `β=1/7`.** `t=1/16` (`γ=1/4`): `D t=7/32≤15/49` (exact cross `343≤480`), `2Et=1/8≤15/64` (`8≤15`), `(t+16/3)t²=259/12288≤1/32` (`8288≤12288`). `R1/D=30/343`, `R2/(2E)=15/128`, `t_θ∈(19/250,77/1000)` (exact cubic evaluations in log), so `t_max(1/7)=t_θ`.

**Literal-order counterexample (`COUNTEREXAMPLE` to displayed §4.1 ⇒ (4.28)).** Smith §4.1 fixes `γ` with `0<γ≤min(γ_B,e^{-10})`, `4Eγ²≤1`, `C_1γ²(1+log(1/γ))^{20}≤A_L/2` before introducing `β_B`. Take any rational `γ≤e^{-10}`, e.g. `γ=1/40000`, and `E=1/(4γ²)=4·10⁸`. Then `4Eγ²=1`, but `2Eγ²=1/2>15/64≥R2(β)` for all `β∈(0,1/7]`; the second inequality of (4.28) fails for every permitted `β_B`. With `D=1,A_L=1,C_1=10^{-30}`, the remaining displayed §4.1 inequalities also hold (`γ<e^{-10}`, `(1+log 40000)^{20}<12^{20}`, `10^{-30}γ²12^{20}≤1/2`). Hence the printed order requires either fixing `β_B` first or adding (4.28) to §4.1; a prior report's recommendation is confirmed quantitatively.

---

## 3. Theorem 2 - Sharpness of `n_0=ceil(8E/A_L)` and the `1/4` window constant (`PROVED`)

Let `A=A_L>0`, `E>0`, band data `u_k−u_n=Σ_{j=k}^{n−1}B_{j+1}` satisfying (4.29)/(band): `1/2 A(n−k)−2E ≤ u_k−u_n ≤ 3/2 A(n−k)+2E`, `|B_{j+1}|≤D′`, terminal `u_N=h` with `h≥γ^{-2}+2E`, and admitted `u_j≥γ^{-2}`.

**Upper/sharp theorem.** For every admissible band history and `m=N−k`, `u_k−u_N ≥ 1/2 A m−2E ≥ 1/4 A m` iff `m≥8E/A`; thus the third line of (4.31) holds for all `m≥n_0=ceil(8E/A_L)` (Smith's proof). It is best possible: for any integer `1≤m<8E/A_L` define
`B_1=A/2−2E`, `B_2=…=B_m=A/2`, `u_N=h`, `u_k=u_N+Σ_{j=k}^{N−1}B_{j+1}`.
Then:
- band lower for `k≥1`: `u_k−u_N=(N−k)A/2 ≥ A/2(N−k)−2E`; for `k=0`: `N A/2−2E` (equality);
- band upper: trivial since `−2E≤3A/2 m+2E`;
- increments: `|A/2−2E|≤3A/2+2E`, `A/2≤D′`;
- admitted: `min_j u_j≥h−2E≥γ^{-2}`;
- third bound at `k=0`: `u_0=h+A m/2−2E < h+A m/4` iff `m<8E/A`. Thus no lower threshold than `n_0` works, and `1/4` is sharp (at `m=8E/A` equality in both band lower and third bound for the extremal `B_1`).

**Full Prop.-4.30-compatible rational witness.** `A_L=1,E=1,D′=7/2,β_B=1/7,κ_*=8,C_8=16/3,θ_B=1/32,γ=1/4,t=1/16,h=18,N=7`. (4.28) holds (Theorem 1 certificate). `B=[−3/2,1/2,1/2,1/2,1/2,1/2,1/2]`; `u=[39/2,21,41/2,20,39/2,19,37/2,18]`; all `u_j≥16=γ^{-2}`, `h−2E=16=γ^{-2}`; all pairs satisfy Prop. 4.30's `g_n²/g_m²` comparisons and `g_m≤(1+β_B)g_n`; power-sum `Σ_{j=0}^7 u_j^{-4} ≤ (γ²+C_8)γ⁴ u_7^{-1}` holds exact; yet at `m=N=7`: `u_0=39/2=78/4 < 79/4=h+7/4`. For `m=8` the analogous extremal history (`B_1=−3/2`, seven more `1/2`) gives `u_0=h+2=h+A(m/4)` equality, verifying sharpness. A prior report's witness used `γ=1/2` with `D′=7/2`, which violates (4.28) first inequality (`7/8>15/49`); the corrected witness above is fully inside Prop. 4.30's hypotheses.

---

## 4. Theorem 3 - LF2 density envelope cannot imply clustering/gap (`COUNTEREXAMPLE`, exact)

Let `V` be any finite set of `2N` sites split into `N` pairs `(x_i,y_i)`; `μ` uniform product on `σ∈{±1}^V`; fix `0<ε<1` and set
`f(σ)=∏_{i=1}^N (1+ε σ_{x_i}σ_{y_i})`, `dν=f dμ`.
By independence of distinct pairs:
- `∫ f dμ = 1` and `f>0` (since `1−ε>0`), so `ν` is a probability with density `f` w.r.t. `μ`;
- `(1−ε)^N ≤ f ≤ (1+ε)^N`, hence with `|T|=2N`, `E_+ = (1/2)log(1+ε)`, `E_-=(1/2)log(1/(1−ε))` (constants independent of `N`, and arbitrarily small as `ε→0`), the LF2/Smith-B4 density envelope `e^{-E_-|T|}≤f≤e^{E_+|T|}` holds;
- `E_ν[σ_{x_i}σ_{y_i}] = E_μ[(1+εσ_{x_i}σ_{y_i})σ_{x_i}σ_{y_i}] = ε` exactly, for every pair and every distance `d(x_i,y_i)`; `E_ν[σ_{x_i}σ_{x_j}]=0` for `i≠j`.

Thus no connected correlation decay `≤C e^{-m d}` with any `m>0`, no mass gap, and no uniform finite-size defect can follow from a two-sided density envelope with fixed `E_±` alone: distances can be made arbitrarily large while correlation stays `ε` (and `ε` is arbitrary in `(0,1)`). This does not contradict LF2; it proves the exact scope: LF2 p.356 `E_±` independence is an extensive density bound only, not an IR/gap input. Exact enumerations for `N=1,2` and `ε=1/2` are in `checks.log` §C (values, mean `1`, pair correlation `1/2`, cross correlation `0`).

---

## 5. Theorem 4 - OS-transfer logical separations (`PROVED` Gaussian models)

### 5.1 Models

**(A) B4-symmetrized anisotropic Gaussian mixture.** On `R⁴`, for `j=0,1,2,3` let `μ_j` be the centered Gaussian field with momentum covariance
`Ĝ_j(p) = (1 + 4p_j² + Σ_{i≠j} p_i²)^{-1}` (so coordinate `j` has anisotropic coefficient `a²=4`, others `b²=1`, mass `m=1`), and `μ = (1/4)Σ_j μ_j`. Then:
- **Temperedness (`E0′`)**: `0<Ĝ_j(p)≤1/(1+|p|²)` up to `4` in one coordinate, so `G_j∈S′`/tempered; finite moments.
- **Reflection positivity (`E2`)**: for each `j`, `Ĝ_j>0` is even in every momentum and the time-reflection half-space kernel `K_j(x,y)=G_j(x−θy)` is positive semidefinite: integrating `p_0` if `j≠0`, or the special spatial momentum if `j=0`, yields a positive `e^{-ω(x_0+y_0)}` kernel and hence `∫_{x0>0,y0>0} f(x)f(y)G_j(x−θy)=∫ dp′ |∫_0^∞ f(x0,p′)e^{-ω x0}dx0|² C(ω)^{-1} ≥0`. A convex combination of RP measures is RP.
- **Symmetry/translation (`E3`, translations)**: centered scalar Gaussian fields; momentum kernels translation-invariant.
- **`B4` covariance**: signs preserve all `p_i²`; coordinate permutation maps `Ĝ_j→Ĝ_{π(j)}`, so the equal-weight average is invariant. Exact check of all `384` signed permutations on a rational test grid.
- **Positive gap `E` and `E4` all directions**: denominators are analytic in `|Im p_i|<δ` and the transfer Hamiltonian has spectrum `≥m/max(2,1)=1/2>0`; `G_j` (hence the mixture) decays exponentially in every direction.
- **Violation of `E1`**: put `p=(1,0,0,0)`, `q=(1/2,1/2,1/2,1/2)` (both `|p|²=|q|²=1`). Direct exact calculation:
  `Ĝ(p)=(1/4)(1/5+3/2)=17/40`, `Ĝ(q)=1/(1+1+3/4)=4/11`; difference `27/440≠0`. An `O(4)`-covariant Schwinger two-point function has radial Fourier transform, contradiction.

**(B) Isotropic massless scalar.** `Ĝ_0(p)=1/|p|²` on `R⁴`: translation, `B4` (indeed `O(4)`), `E2` by positive spectral density, `E3`; so `E1` holds. But `G_0(x)=1/(4π²|x|²)`: along a coordinate axis it decays only polynomially, so `E4` fails, and `H` has spectrum `[0,∞)` (no gap `E`).

**(C) Positive implication.** If a scalar/tensor-covariant hierarchy satisfies `E1` (`O(4)` covariance) and `E4` along coordinate axes with rate `m`, then rotating axes gives `|S(x+d)−S(x)S(d)|≤C e^{−m|d|}` along every unit direction `u` (`d=r u`), i.e. full `E4` at the same rate. No converse to (A)/(B) holds.

### 5.2 Consequence for the Smith UV-OS chain

Smith Thm 1.1(a) supplies `E0′, E2, E3`, translations, `B4` covariance; model (A) satisfies all of these **plus `E` and full `E4`** yet violates `E1`. Therefore `E1` cannot be obtained from the unconditional Smith axioms even with the gap `E`; the `(I2)`/F3 route of `thm:euclidean(ii)`, or an additional O(4)-restoring input, is logically necessary. Model (B) shows `E1+E2+E3+trans+B4` does not give `E4` or `E`. Thus the exact conditional edges `E ⇒ E4_coord`, `E+(I2) ⇒ E1_scalar`, `E+(I2)+E1 ⇒ Wightman(H_0,D_0)` are not simplifiable by dropping `E`/`(I2)`. (All models are continuum Euclidean field examples, not the 4D Wilson measure; no actual-Wilson counterexample is claimed.)

---

## 6. Fresh print-lock/source verification and patch ledger (`QUOTE`/file scan)

Read-only exact scans (no shared-file edits) confirm and refine a prior report:
- `sec03.tex`: `β_B∈(0,1/7]` line 2673; `κ_*>6` line 2674 (CRE p.263 OCR `κ0≥7`; fix `κ_*≥7` or 8); `γ` equation line 607 precedes `β_B`; `(4.28)` lines 2681-2685; `n_0` line 2697; `β_B=0` obstruction discussion lines 4003-4010.
- Lean literal `0 ≤ βB`: **13 lines in 11 files** listed in §0.7 plus `Main10_1.lean:93` `0 ≤ c.βB`; patch to `0 < βB` (and `βB ≤ 1/7` where B4 constant exposed) remains unapplied. `B6_3.lean` uses a separate `β₀`, do not conflate.
- LF2 OCR p.356 E± sentence present; literal `0.31` count = 1 in LF2 (intro p.355); no page-image check performed. CRE `0.33` count 2 (pp.246,262), `0.31` count 0 inherited from prior reports and consistent with our locator reads.
- Patch list unchanged: add `Bal85v` to B1; narrow B2 to Theorems 3.1-3.4,3.7,3.9-3.11 (+3.12 with covariant-Laplacian exception), Cor 3.5,3.6,3.8, delete unprinted `C^{-1}` walk clause and reroute margin through Lemma 4.22(O1)+row sum `C_co S_4(κ_A)`; replace literal (0.31) in B4 by Remark 4.7 comparison/summation/window form; fix `β_B∈(0,1/7]` before `γ`; `κ_*≥7`; `HD=0` wording → zero-current critical backgrounds. Remark 4.7 remains `PROOF SKETCH WITH GAPS` (source reading, not printed theorem).

---

## 7. Exact checks and reproducibility

`checks.py` (pure Python 3 stdlib, `fractions.Fraction`; no floats) → `checks.log`, **62 PASS / 0 FAIL**:
- §A (17 checks): `R1,R2` identities/positivity; feasible rational certificates at `β=1/7,1/10,1/1000,10^{-6}`; cubic root bracket `(19/250,77/1000)`; monotonicity; `β=1` feasible; literal-order counterexample exact inequalities.
- §B (14 checks): general band witness for every `m=1..7<n_0`; full Prop.-4.30-compatible witness at `β=1/7,γ=1/4,h=18,N=7`; all pairwise comparisons and power-sum inequality; equality at `m=8=n_0`.
- §C (9 checks): LF2 product density enumerations `N=1,2` exact (`ε=1/2`), normalization/range/correlations.
- §D (7 checks): kernel values `17/40`, `4/11`, difference `27/440`; `B4` 384-element invariance on rational test grid; positive component kernels.
- §E (15 checks): Smith `sec03.tex` substrings/order, LF2 OCR snippet/`0.31` count, Lean `0 ≤ βB` inventory.

Run: `python3 checks.py` from repo root (exit 0 iff PASS). No external code or repo script was executed; only read-only reads and our own exact arithmetic.

---

## 8. Status table

| Item | Result | Label |
|---|---|---|
| Smith Prop. 4.30 (4.28) feasible set | `(0,t_max(β_B)]` nonempty iff `β_B>0`; `t_max` exact; `β_B≤1/7` not algebra-forced | `PROVED` exact algebra |
| Displayed §4.1 (`γ` before `β_B`) ⇒ (4.28) | False; explicit rational instance `γ=1/40000,E=4·10^8` fails second inequality for all `β_B≤1/7` | `COUNTEREXAMPLE` formal |
| Window threshold `n_0=ceil(8E/A_L)`, constant `1/4` | Sharp; admissible witnesses fail every `m<n_0`; full Prop.4.30-feasible witness `u_0=39/2<79/4` at `m=7`; a prior report band witness `γ=1/2` corrected | `PROVED` + exact witness |
| LF2 p.356 density envelope | Exact product family with fixed/arbitrarily small `E_±` and correlation `ε` at arbitrary distance; no gap/clustering/defect consequence | `COUNTEREXAMPLE` model; LF2 `E_±` independence `QUOTE` |
| OS axioms separation | `B4`-symmetrized anisotropic Gaussian: `E0′,E2,E3,E,B4,E4` hold, `E1` fails (`17/40≠4/11`); massless Gaussian: `E1` holds, `E4/E` fails; `E1+E4_coord⇒E4` | `PROVED` Gaussian models |
| OS transfer dependency edges | `E⇒E4_coord`; `E+(I2)⇒E1_scalar(D_0,S_{n,≠})`; `E+(I2)+E1⇒Wightman(H_0,D_0)`; nonscalar E1 extra `(SD)/Ward/(AN)` | `PROVED-CONDITIONAL` (premises `OPEN`) |
| Smith print locks | `β_B` positivity/order, `κ_*≥7`, B1/B2 citations, Remark 4.7 reading, Lean `0<βB` sites | `QUOTE`/file scan; patch pending |
| Actual 4D SU(2) Wilson `E, (I1), (I2), E1/E4, Wightman, uniqueness, mass gap` | not proved/refuted here; Clay remains `OPEN`; 0 breakthrough claims | `OPEN` |

---

## 9. Public submission and credits

- Submitted public-only via `python3 the submission tool --wave the current campaign --slot this report --title "UV-transfer comparison feasibility, sharp window threshold, and constructive OS/density counterexamples" --summary "Exact feasible set and sharp window witness for Smith Prop. 4.30; LF2 density-envelope no-go; B4-symmetrized Gaussian E1/E4 separation." --theme existence --src REPORT.md --dest research/W38_292_UV_TRANSFER_SHARPNESS_AND_OS_SEPARATION.md` from `the working archive`; `the public repository` not edited.
- Credits/licences (cite only; no external files copied): T. Balaban, CMP 119 (1988), CMP 122 (1989), CMP 109 (1987), CMP 99 (1985), CMP 102 (1985) (`README`/a prior report locators); Smith TeX/Lean snapshot `sec03.tex` and `lean_src/Existence/` (read-only, native project files); prior internal audits a prior report, prior reports, a prior report (cross-checked, not copied as proof); a prior report external survey only for statement-fidelity context; no unlicensed external repo content used.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
