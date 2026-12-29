# Adversarial red-team audit of the shortest actual-Wilson proof chain and the constructive UV/RG leaf

## Integrator card

- **Exact claims / labels.**
  1. **`ERRATUM` (coarse UV feasibility recipe; arithmetic, exact).** The one-bound recipe `β_B=1/7` and `0<γ²≤15/(49D')` (with `D'=3A_L/2+2E`) stated for `UV_FEAS` in the 37-node UV-OS certificate and repeated in the repaired-DAG report and its theorem card is **not sufficient** for Smith's Prop. 4.30/UV_FEAS conditions. Explicit counterexample: `A_L=1, E=9, D'=39/2, γ²=10/637 = 15/(49D')` gives `D'γ²=15/49 = R1(1/7)` but `2Eγ²=180/637 > 15/64 = 1-(1+1/7)^{-2}`. The witness `A_L=1, E=0, γ²=15/343` likewise satisfies only the first bound and need not satisfy the summation bound `(γ²+C_{κ_*})γ⁴≤θ_B` (e.g. fails it for illustrative `C=1, θ_B=1/1000`). **Correction:** choose `β_B=1/7` and then `γ>0` sufficiently small satisfying `γ≤min(γ_B,e^{-10})`, `4Eγ²≤1`, `C_1γ²(1+log(1/γ))^{20}≤A_L/2`, `D'γ²≤15/49`, `2Eγ²≤15/64`, `(γ²+C_{κ_*})γ⁴≤θ_B`, and the finitely many Smith smallness conditions; this set is nonempty because every right-hand side is positive at `γ=0` and each condition holds for all sufficiently small `γ>0` (Smith `sec03.tex:4003-4010`). So **`UV_FEAS` survives as an existential `PROVED` node**; the displayed single-bound recipe is the erratum. The canonical two-bound/eta criterion is unaffected.
  2. **`PROVED` (confirmations; exact finite graph/arithmetic).** The 37-node UV-OS graph's 36-node seed is acyclic with **51** edges (the report text says 50: count erratum), and its `UV_FEAS` extension is 37 nodes/52 edges changing exactly 14 downstream frontiers by `∪{UV_FEAS}`; the 10 open/gap cut-sets reproduce. The legacy 56-node graph is internally consistent (`GAP_TARGET` 7 bundles/18 cuts; unique 8-leaf existence bundle; `CLAY_SU2` 7 bundles sizes `[9,10,11,11,11,12,13]`/26 cuts; `CLAY_ALL_G` 7 bundles/27 cuts). Against the finer frontiers the legacy existence bundle is insufficient (it omits `R47`, `E_WILSON`, four frame/sharp-time leaves, and over-couples `I1_OPE`), and the 8-leaf repaired bundle `B_ex={BALABAN_B1_B3,R47,I2_STRESS,E_WILSON,AN_FRAME,SD_FRAME,WARD_FRAME,SHARP_TIME}` is sufficient and minimal under its coarse `BAL` single-leaf convention.
  3. **`ERRATUM` / granularity correction to the "exact 8-leaf" claim (finite graph, exact).** Under the corrected 5-leaf `OS_BASE` open cut-set `{B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47}` (with `BAL_PRINT` accepted printed input and `UV_FEAS` constructible), the exact unique existence/Clay bundle has **11 leaves** = those five plus `{I2_STRESS,E_WILSON,AN_FRAME,SD_FRAME,WARD_FRAME,SHARP_TIME}`, with 11 singleton cuts; `CLAY_ALL_G` has 12 leaves/12 cuts (10/10 and 11/11 if `B5`/`B6` are lumped as `B5_B6_READ`). The 8-leaf count is exact only at the coarse `BAL=1 leaf` convention and must not be quoted as the final leaf-explicit count. The 6-leaf shortest `OS_BASE + gap` chain and 11-leaf full Wightman chain of the canonical graph agree with this refinement.
  4. **`ERRATUM` (source/quantifier precision).** (i) The 37-node report's `{R47}`-only open cut suppresses the four open Balaban/Smith reading leaves; the true open-leaf cut-set of `OS_BASE` is the five leaves above. (ii) The actual-DS1 obstruction report's own §7 states the same 5-leaf cut-set, so its phrase "minimal remaining `R47` lemma" must be read as the R47 sub-leaf, not the sole open UV/RG leaf; its arithmetic obstruction theorem itself **survives** audit (below). (iii) The repaired-DAG report's `E_WILSON` card `∃ℓ0,K: D_N(h;ℓ0)≤2/137 ∀N≥K` omits the admissible-side `ℓ0∈2M_Bℕ`, exact-shooting tuning `β_N(h)`, and `h≥e^{20}, L≥13` quantifiers present in the source contract. (iv) the C14 bridge report's `s_*=2/137` collides with the 37-node report's `s_*=e^{x_*}-1=0.002715251454291…`; use `s_seed=2/137` (already normalized in the canonical synthesis). (v) `H2_DIAG_IR`/`H2_DIAG` are consistent aliases on the Smith-matched tower split, but the alias must be recorded explicitly.
  5. **`PROVED` (red-team survival of the R47 actual-DS1 obstruction).** Independent exact verification of the actual state-dependent `DS1/DS2` threshold theorem and its two explicit counterexamples: at `A=E=10^{11}, γ=10^{-6}, h=1.2×10^{12}`, the history `u=(1.3,1.1,1.2)×10^{12}`, `b=(2×10^{11},-10^{11})`, `ε=0` satisfies `DS1/DS2` and has `u_1-u_2=-10^{11}<0`; at `A=4, v=10^9, E=101/100, η=2`, `b_0=501/100, b_1=99/50, ε_1=-99/50` gives `u_1=u_2=10^9+101/50`, `u_0=10^9+703/100`, certified `2r(1+2.02×10^{-9})>1.98` (strict actual `DS1`), and worst-case thresholds `<0.501`, `<1.001` are exceeded by `E=1.01`. Exact thresholds `2E+e_*≤3A/4` (fixed `A/4` bound) and `2E+e_*<A` (positive all-window `(LIT)`) survive. This is a model-parameter-class obstruction of the literal `(0.31)` all-window lower half, not a closure of `R47` or of the four companion reading leaves.
  6. **`OPEN`:** all actual 4D SU(2) Wilson targets remain open, including the five `OS_BASE` reading leaves, `E_SEED`, `I2`, frame/sharp-time inputs, Wall-II leaves, existence, mass gap, and Clay. No actual-Wilson theorem is proved or refuted.
- **Scope.** Exact finite AND-OR graph enumeration, exact rational/Decimal arithmetic decisions, and the model-parameter `DS1/DS2` band class only. The coarse UV_FEAS counterexample is exact rational arithmetic about a parameter recipe; the actual-DS1 obstruction is model-parameter class only. No toy, finite-model, conditional, or adjacent-dimension result is promoted to actual Wilson.
- **Constants.** `R1(1/7)=15/49`; `R2(1/7)=15/64=1-(1+1/7)^{-2}`; counterexample `D'=39/2`, `γ²=10/637`, `D'γ²=15/49`, `2Eγ²=180/637>15/64`; `C*=1708/25`; `q=3416/3425`; `1-q=9/3425`; rigorous rational bracket `0.002631195<log(3425/3416)=0.002631195787865…<0.002631196`; `3/274+1/274=2/137`; `512/35072=2/137`; `δ_10^max=25/1708·(3416/3425)^{1024}=9.8926626483×10^{-4}>1/8192`; `δ_11^max=6.6861213784×10^{-5}<1/8192`; `x*=0.002711571818314235`; `s*=e^{x*}-1=0.002715251454291…`; `x0=13/5000`; `Φ_*(x0)=0.0143001164…<2/137`; `15 log2>700·(2/137)>2/137`; `e` bracket `[2.7182818,2.7182819]`; `m*imp≤1/(32e²)=0.004229228…`, `m*≤8/(625e²)=0.001732292…`; `625/256·16/625=1/16`; `ϖ=min(1/2,1/C_A)/Γ≤1/2` (equality iff `C_A≤2, Γ=1`); `h_2(q)=3/4+q²/(q²+1)²`, `h_2(2)=91/100`, `h_2(4)=931/1156`; `C_sec^(1)=79/20,101/18,4019/576,730531/69632→18`; refined bundle sizes 11 (10 lumped) and 12 (11); `r(1+2.02×10^{-9})>0.999`, `r(1+4×10^{-9})>0.999`.
- **Files.** `CLAIM.md`, `REPORT.md`, `redteam_checks.py` (pure Python 3 stdlib, deterministic, no file/network reads), `redteam_checks.log` (**77 PASS / 0 FAIL**), `submission.log`.
- **One-line public summary.** An independent adversarial audit verifies the exact shortest-DAG bundle arithmetic and the sharp actual-DS1 obstruction of the R47 all-window lower bound, while correcting the coarse UV-feasibility recipe, the exact leaf count under the finer 5-leaf Balaban/Smith frontier (11 leaves, not 8), and several quantifier and notation slips; all actual Wilson leaves remain open.
- **Opening exploited.** The leading C22 UV/RG and DAG claims: the 37-node UV-OS graph and `UV_FEAS` constructibility card, the 56-node consumer DAG and its legacy bundles/cuts, the 52-node refined frontiers, the repaired-DAG report's 8-leaf bundle and theorem card, the 5-leaf `BAL_FULL` OPEN-cut counterexample, and the actual-DS1 threshold report; plus the canonical synthesis's granularity hierarchy.
- **Ledger item moved.** **C22-L4** (`R47` actual-DS1 all-window obstruction confirmed; coarse UV feasibility recipe corrected; 5-leaf `OS_BASE` cut-set and edge-count errata finalized; `UV_FEAS` remains constructible, `R47` not closed) and **C22-L1** (exact leaf/constant/cut table audited: legacy 9→coarse repair 8→refined 11 leaves; 77/0 certificate supersedes earlier draft logs). Secondary evidence to **C22-L6** (acyclicity/scope) and **C22-L7** (corrected theorem cards).

---

## 0. Supersession of earlier draft logs

Earlier in-session draft logs (`56 PASS / 4 FAIL`, and before that a crash on an undeclared node) were checker defects, not mathematical findings: an incorrect `atanh` transform that doubled `log(3425/3416)`, an illustrative `θ_B` threshold arithmetic slip, an equality-vs-inequality test in an explicit bound sample, and the resulting matched-length comparison. The final `redteam_checks.py` fixes these and logs **77 PASS / 0 FAIL**. The one substantive arithmetic erratum found in the draft (the UV_FEAS counterexample `A=1,E=9,γ²=10/637`) was independently validated by the C22 deputy reconciliation and the Chief synthesis; this filed report supplies the required 0-FAIL certificate.

## 1. C22-L4: constructive UV/RG chain audit

### 1.1 Graph and smallest open leaf

The 36-node UV-OS seed graph has 51 AND-edges (report text: 50 - erratum) and is acyclic; its frontiers reproduce (`OS_BASE={BAL,R47}`, `STRESS={BAL,I2,R47}`, `OPE={BAL,I1,R47}`, `GAP={BAL,E,R47}`, scalar Wightman `={BAL,E,I2,R47}`, full frame Wightman adding `AN_FRAME,SD_FRAME,WARD_FRAME,SHARP_TIME`). Adding constructible `UV_FEAS` yields 37 nodes/52 edges, acyclic, changing exactly the 14 downstream frontiers by `∪{UV_FEAS}`; all 10 open/gap cut-sets reproduce, with `R47` in every one and `OS_BASE` having the one-leaf coarse cut `{R47}`.

However `BAL` is not one open leaf: splitting `BAL = BAL_PRINT + B5_READING + B6_READING + SMITH_4.5 + SMITH_5-11` (accepted printed input plus four open source-reading leaves) gives the true `OS_BASE` open cut-set `{B5_READING,B6_READING,SMITH_4.5,SMITH_5-11,R47}`. This is exactly the 5-leaf cut-set confirmed by the C13 synthesis/red-team reports and acknowledged in §7 of the actual-DS1 report. Thus `R47` is the named failing sub-leaf (`PROOF SKETCH WITH GAPS`), not the only open UV/RG leaf.

### 1.2 UV_FEAS erratum and corrected bound

Smith's Prop. 4.30 (`sec03.tex:2679-2707`) requires, for `β_B∈(0,1/7]`, the three inequalities
`D'γ² ≤ (1+β_B)²−1 = R1(β_B)`, `2Eγ² ≤ 1−(1+β_B)^{-2}`, `(γ²+C_{κ_*})γ⁴ ≤ θ_B`, plus finitely many further smallness conditions (`sec03.tex:607-615, 4003-4010`). At `β_B=1/7`, the first two right-hand sides are `15/49` and `15/64`. The coarse recipe `0<γ²≤15/(49D')` enforces only the first. Exact counterexample:

```
A_L=1, E=9  =>  D'=3A_L/2+2E=39/2
γ²=10/637 = 15/(49D')  =>  D'γ²=15/49=R1(1/7)  (first holds)
2Eγ² = 18·10/637 = 180/637 > 15/64  (second fails; 180·64=11520>9555=15·637)
```

The published witness `A_L=1,E=0,γ²=15/343` checks only the first bound (`D'γ²=45/686≤15/49`, max `γ²=10/49`); it gives `(γ²+1)γ⁴>1/1000`, so it is not a universal witness for arbitrary `θ_B`. **Corrected construction:** fix `β_B=1/7`; choose `γ>0` satisfying all of the above inequalities and the smallness list. Nonemptiness is Smith's own argument: each condition holds for all sufficiently small `γ>0` because all right-hand sides are positive at `γ=0` (`β_B>0, θ_B>0`); explicitly one may first take `γ²≤min(15/(49D'), 15/(128E))` (when `E>0`) and then shrink `γ` further for the summation and finitely many smallness bounds. Hence `UV_FEAS` remains `PROVED` existentially; only the one-bound summary recipe is an erratum. The canonical synthesis's `UV_FEAS_ETA` two-bound/eta criterion is unaffected.

### 1.3 R47 actual-DS1 obstruction survival audit

The actual state-dependent threshold report is independently verified at the level of its exact claims:
- Lemma 1 derivative: `d log r/d log x = −1+10/(1+½log(vx)) ≤ −1+10/11 < 0` for `v≥e^{20}`; `r(1)=1`, `r` strictly decreasing; fixed point `e_*∈(0,η)` unique.
- Counterexample 5.1 (`A=E=10^{11}, γ=10^{-6}, η=A/4`): `B=(0,2×10^{11},1×10^{11})` has `DS2` deviations `0,+E,−E`; `u=(1.3,1.1,1.2)×10^{12}`, `b=(2×10^{11},−10^{11})`, `ε=0` satisfies `DS1`; all `u_j≥v`; `u_1−u_2=−10^{11}<0` violates `(LIT)` and the fixed `A/4` bound.
- Counterexample 5.2 (`A=4, v=10^9, E=101/100, η=2`): `b_0=501/100, b_1=99/50, ε_1=-99/50`; `B_1=501/100`, `B_2=699/100`, deviations `+E,-E`; `u_2=u_1=10^9+101/50`, `u_0=10^9+703/100`; `4Eγ²=101/(2.5×10^{10})<1`; `2r(1+2.02×10^{-9})>1.98` and `2r(1+4×10^{-9})>1.998`; worst thresholds `<0.501` and `<1.001` are exceeded by `E=1.01`.
- Threshold algebra `2E+e_*≤3A/4` / `<A` and worst-case `bar_e_*` comparisons survive.

**Scope erratum only:** the report's own §7 gives the true 5-leaf audit cut-set, whereas its headline "minimal remaining R47 lemma" could be misread as R47 being the unique open UV/RG leaf. The obstruction is sharp for the R47 all-window lower-half subquestion in the actual-DS1 model-parameter class; it does not close `R47` or the four other reading leaves.

## 2. C22-L1: shortest-DAG audit

### 2.1 Legacy graph, coarse repair, and refined count

All counts were recomputed from independent rule encodings (no seed code imported):
- Legacy 56-node graph: acyclic; `GAP_TARGET` 7 bundles/18 cuts (all cuts contain `E_WILSON`); `EXIST_AXIOMATIC_SU2` unique 8-leaf bundle sufficient/minimal **within its own graph**; `CLAY_SU2` 7 bundles `[9,10,11,11,11,12,13]`/26 cuts; `CLAY_ALL_G` 7 bundles/27 cuts.
- Against the finer frontiers, the legacy existence bundle is insufficient (`R47` and five other leaves absent; `I1_OPE` non-load-bearing for existence). The repaired graph gives `B_ex` (8 leaves) unique/minimal, shared leaves `{BALABAN_B1_B3,I2_STRESS}`, symmetric difference 12, Jaccard `1/7`; `CLAY_SU2` one bundle `B_ex`/8 singleton cuts; `CLAY_ALL_G` one size-9 bundle/9 cuts; `GAP_TARGET` preserved 7/18; `BAL`-accepted convention sizes 7/8.
- Refined `BAL_FULL` granularity (`BAL_PRINT` accepted; four open reading leaves): unique existence/Clay bundle is **11 leaves** (`B5_READING,B6_READING,SMITH_4_5,SMITH_5-11,R47,I2_STRESS,E_WILSON,AN_FRAME,SD_FRAME,WARD_FRAME,SHARP_TIME`), 11 singleton cuts; `CLAY_ALL_G` size 12/cuts 12. Lumping `B5_READING,B6_READING` as `B5_B6_READ` gives 10 leaves/10 cuts (all-G 11/11). The legacy 9-leaf Clay chain, coarse 8-leaf repair, and refined 11-leaf full-Wightman bundle are different granularities, not competing results; the coarse repaired-DAG 8-leaf claim is exact only as a coarse repair.

### 2.2 Theorem-card and notation corrections

- `UV_FEAS` card: replace the one-bound recipe with the corrected set in §1.2.
- `E_WILSON` card: state `∃ admissible ℓ0∈2M_Bℕ, K≥1: D_N(h;ℓ0)≤2/137 ∀N≥K` along the exact-shooting sequence `β_N(h)`, with `h≥e^{20}`, `L≥13` (dyadic sides `ℓ_N=2^{j_N}ℓ0`, `N2^{-j_N}→0`); constants `C*=1708/25, q=3416/3425, 1−q=9/3425` and gap `≥ℓ0^{-1}log(3425/3416)` unchanged.
- `s_*` collision: use `s_seed=2/137` for the defect threshold and reserve `s_*=e^{x_*}-1=0.002715251454291…` for the single-cubic trace threshold.
- `H2_DIAG_IR`/`H2_DIAG` alias on the Smith-matched tower split: consistent, record alias.
- Wall-II menu bundles G3-G6 in the legacy table are inherited from earlier-corpus quoted theorems and are not re-certified by the six named report seeds; mark them inherited-unreplicated if quoted in a public card. This does not affect the shortest chain (G1 `{E_WILSON}` and G2 One-Cube route).

### 2.3 Exact constants verified

The audit re-derives rigorously: `R1/R2(1/7)`; `C*, q, 1−q`; rigorous rational `log(3425/3416)∈(0.002631195,0.002631196)` via the `atanh(9/6841)` series; `3/274+1/274=2/137`; `512/35072=2/137`; `δ_10^max>1/8192>δ_11^max`; `x0, Φ_*(x0)<2/137`; Decimal `x*` residual `<10^{-15}` for `2/137` and `e^{x*}-1`; `15log2>700·(2/137)` with rational log2 bracket; `e` Taylor bracket and `m*imp, m*` ceilings; `625/256·16/625=1/16`; route ceiling `ϖ≤1/2` with equality iff `C_A≤2, Γ=1` (grid plus algebraic proof); matched-length improvement `1/(32e²)>(8/5)log(3425/3416)`; `h_2` identity and values; exact `C_sec^(1)` table and limit 18.

## 3. Reproducibility

`python3 redteam_checks.py` (pure Python 3 stdlib, deterministic, no reads/network/writes except stdout) prints **77 PASS / 0 FAIL**; `redteam_checks.log` is the captured output. Sections: A/A2 constructive UV/RG graph, edge-count erratum and UV_FEAS counterexample; B legacy/coarse/refined DAG bundles and cuts; C exact constants, quantifiers and notation; D actual-DS1 threshold and counterexamples.

## 4. Final labels

- **`PROVED`:** graph counts and acyclicity for legacy, coarse-repaired and refined-DAG presentations; `UV_FEAS` existential constructibility after correction; actual-DS1 threshold theorem and both explicit counterexamples (model-parameter class); exact constants listed above; red-team 77/0 certificate.
- **`ERRATUM`:** coarse `UV_FEAS` one-bound recipe; legacy existence bundle insufficiency relative to finer frontiers; `{R47}`-only open cut suppresses four reading leaves; 8-leaf count is coarse-only (refined 11, lumped 10); 37-node report edge count 50→51; `E_WILSON` card quantifier omission; `s_*` symbol collision; actual-DS1 obstruction report's "minimal remaining R47 lemma" scope wording.
- **`OPEN`:** actual 4D SU(2) Wilson `OS_BASE` readings `B5_READING, B6_READING, SMITH_4.5, SMITH_5-11, R47`; `E_SEED`, `I2`, frame/sharp-time inputs, Wall-II leaves, actual existence, continuum, mass gap, Clay.

---

**Archive context:** [README](../README.md) | [Research index](INDEX.md) | [Attack map](../docs/ATTACK_MAP.md) | [Evidence policy](../docs/EVIDENCE_POLICY.md) | [Errata](../ERRATA.md)
